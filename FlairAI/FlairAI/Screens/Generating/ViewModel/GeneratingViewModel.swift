//
//  GeneratingViewModel.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import Foundation
import SwiftUI
import PhotosUI

class GeneratingViewModel: ObservableObject {
	@Published var stateScreen: GenerationState = .welcome
	
	@Published var gender: Gender = .empty
	@Published var keyThemes: KeyThemes = .empty
	@Published var scenario: ScenarioType = .empty
	
	@Published var selectedPhotoItems: [PhotosPickerItem] = []
	@Published var selectedImageDataList: [Data] = []
	@Published var selectedImages: [UIImage] = []
	
	@Published var generationMessahes: [String] = []
	@Published var errorMessage: String?
	
	@Published var generation: Bool = false
	
	let historyStorage = HistoryStorage()
	
	func getAddImageText() -> String {
		var text: String = ""
		
		switch scenario {
			case .tinder:
				text = "Upload partner’s profile \nscreenshot"
			case .ig:
				text = "Upload IG profile screenshot"
			case .ask:
				text = "Upload chat screenshot"
			case .empty:
				text = ""
		}
		return text
	}
	
	func generate() {
			generation = true
			let base64Images = convertImagesToBase64()

			ClaudeMessageGenerator.generateReplies(
				gender: gender.promtGender,
				tone: keyThemes.promptStyle,
				scenario: scenario.promtScenario,
				base64Images: base64Images
			) { [weak self] result in
				DispatchQueue.main.async {
					guard let self = self else { return }

					switch result {
					case .success(let replies):
						self.generationMessahes += replies
							print("Варианты ответов:", replies)
							
							self.historyStorage.addNewMessages(replies)
					case .failure(let error):
						self.errorMessage = "Something went wrong: \(error.localizedDescription)"
					}
					self.generation = false
				}
			}
		}
	
	func convertImagesToBase64() -> [String] {
		return selectedImages.compactMap { image in
			guard let imageData = image.jpegData(compressionQuality: 0.8) else { return nil }
			return imageData.base64EncodedString()
		}
	}
}


struct ClaudeMessageGenerator {
	enum ClaudeError: Error {
		case invalidURL
		case requestFailed(String)
		case invalidResponse
	}

	//static let apiKey = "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"
	
	static let apiKey = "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"

	static func generateReplies(
		gender: String,
		tone: String,
		scenario: String,
		base64Images: [String],
		completion: @escaping (Result<[String], Error>) -> Void
	) {
		guard let url = URL(string: "https://api.anthropic.com/v1/messages") else {
			completion(.failure(ClaudeError.invalidURL))
			return
		}

		var request = URLRequest(url: url)
		request.httpMethod = "POST"
		request.addValue("application/json", forHTTPHeaderField: "Content-Type")
		request.addValue("2023-06-01", forHTTPHeaderField: "anthropic-version")
		request.addValue(apiKey, forHTTPHeaderField: "x-api-key")

		var content: [[String: Any]] = base64Images.prefix(3).map { image in
			[
				"type": "image",
				"source": [
					"type": "base64",
					"media_type": "image/jpeg",
					"data": image
				]
			]
		}

		let textPrompt = """
		Ты эксперт по общению в чатах. Твоя задача — сгенерировать 3-5 коротких и эффективных вариантов сообщений для продолжения переписки.

		📌 Сценарий: \(scenario)
		📌 Пол собеседника: \(gender)
		📌 Стиль ответа: \(tone)

		Учитывай скриншоты переписки, если они есть. Если нет — ориентируйся на сценарий. Не объясняй свои ответы, просто выдай сами сообщения как список.

		Разрешается использовать эмодзи, если это сделает сообщение живым и привлекательным.

		Пример ответа:

		1. Привет! 😊 Чем занимаешься сегодня?
		2. Ого, выглядит круто! Расскажешь подробнее?
		3. Мне нравится твой стиль 🔥
		4. А как ты относишься к спонтанным приключениям? 😉
		5. Ну что, когда выгуливаем друг друга? 😁

		Сгенерируй свои 3-5 примеров ниже. Делай ответы на английском языке.
		"""

		content.append([
			"type": "text",
			"text": textPrompt
		])

		let body: [String: Any] = [
			"model": "claude-opus-4-20250514",
			"max_tokens": 1024,
			"temperature": 0.9,
			"messages": [["role": "user", "content": content]]
		]

		request.httpBody = try? JSONSerialization.data(withJSONObject: body)

		URLSession.shared.dataTask(with: request) { data, response, error in
			if let error = error {
				completion(.failure(error))
				return
			}

			guard let data = data else {
				completion(.failure(ClaudeError.invalidResponse))
				return
			}

			if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
			   let contentArray = json["content"] as? [[String: Any]],
			   let firstContent = contentArray.first,
			   let text = firstContent["text"] as? String {

				let lines = text
					.components(separatedBy: "\n")
					.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
					.filter { !$0.isEmpty }
					.map { line -> String in
						if let dotIndex = line.firstIndex(of: ".") {
							return line[line.index(after: dotIndex)...].trimmingCharacters(in: .whitespaces)
						} else { return line }
					}

				completion(.success(lines))
			} else {
				let errorText = String(data: data, encoding: .utf8) ?? "No response"
				completion(.failure(ClaudeError.requestFailed(errorText)))
			}
		}.resume()
	}
}
