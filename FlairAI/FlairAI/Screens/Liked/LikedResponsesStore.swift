//
//  LikedResponsesStore.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 10.07.2025.
//

import Foundation

class LikedMessagesStore: ObservableObject {
	@Published private(set) var likedMessages: [PickupLine] = []

	private let key = "likedMessages"

	init() {
		load()
	}

	func isLiked(_ text: String) -> Bool {
		likedMessages.contains(where: { $0.text == text })
	}

	func toggleLike(_ text: String) {
		if isLiked(text) {
			removeLike(text)
		} else {
			let newLine = PickupLine(text: text)
			likedMessages.append(newLine)
			save()
		}
	}

	func removeLike(_ text: String) {
		likedMessages.removeAll { $0.text == text }
		save()
	}

	private func save() {
		if let data = try? JSONEncoder().encode(likedMessages) {
			UserDefaults.standard.set(data, forKey: key)
		}
	}

	private func load() {
		if let data = UserDefaults.standard.data(forKey: key),
		   let decoded = try? JSONDecoder().decode([PickupLine].self, from: data) {
			likedMessages = decoded
		}
	}
}
