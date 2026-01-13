//
//  GeneratingQuestionView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import SwiftUI
import PhotosUI

enum GeneratingQuestion {
	case question1
	case question2
	case question3
	case question4
}

enum ScenarioType {
	case tinder
	case ig
	case ask
	case empty
	
	var promtScenario: String {
		switch self {
			case .tinder:
				return "First message on Tinder"
			case .ig:
				return "Reply to a girl on IG"
			case .ask:
				return "How to ask someone out on a date"
			case .empty:
				return ""
		}
	}
}

struct GeneratingQuestionView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@ObservedObject var viewModel: GeneratingViewModel
	@EnvironmentObject var subscriptionManager: SubscriptionManager
	@StateObject var generationManager = GenerationLimitManager()
	
	@State var currentStep = 0
	let totalSteps = 4
	
	@State var question: GeneratingQuestion = .question1
	
    var body: some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				HStack {
					Button {
						if currentStep != 0 {
							currentStep -= 1
						}
						
						switch question {
							case .question1:
								viewModel.stateScreen = .welcome
							case .question2:
								question = .question1
							case .question3:
								question = .question2
							case .question4:
								question = .question3
						}
					} label: {
						Image(.backButton)
					}
					
					Spacer()
					
					HStack {
						Image(.subtract)
							.resizable()
							.frame(width: 36.8, height: 25.8)
						
						Text("Generate Messages")
							.font(.interTightMedium(size: 18))
					}
					.padding(.trailing, 50)
					
					Spacer()
				}
				.padding(.horizontal)
				
				OnboardingProgressIndicator(totalSteps: totalSteps,
											currentStep: currentStep)
			}
			
			switch question {
				case .question1:
					genderView()
				case .question2:
					keyThemesView()
				case .question3:
					scenarioView()
				case .question4:
					addPhotoView()
			}
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
    }
	
	func genderView() -> some View {
		VStack(spacing: 25) {
			VStack {
				Text("Who ")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				+ Text("Are You Talking \nTo?")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
			}
			.multilineTextAlignment(.center)
			.fixedSize(horizontal: false, vertical: true)
			.padding(.horizontal)
			
			Text("Pick your match’s vibe and gender. Flair AI \nadjusts the lines for the perfect fit.")
				.foregroundColor(.greyText)
				.font(.interTightRegular(size: 18))
				.multilineTextAlignment(.center)
			
			VStack {
				Button {
					viewModel.gender = .male
				} label: {
					HStack(spacing: 15) {
						Image(.maleIcon)
							.renderingMode(.template)
							.foregroundStyle(viewModel.gender == .male ? Color.white : Color.accent)
						
						Text("Male")
							.foregroundStyle(viewModel.gender == .male ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
						
						Spacer()
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.gender == .male ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.gender = .female
				} label: {
					HStack(spacing: 15) {
						Image(.femaleIcon)
							.renderingMode(.template)
							.foregroundStyle(viewModel.gender == .female ? Color.white : Color.accent)
						
						Text("Female")
							.foregroundStyle(viewModel.gender == .female ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
						
						Spacer()
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.gender == .female ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}

			}
			.padding(.vertical)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			
			Spacer()
			
			if viewModel.gender != .empty {
				RoundedBlackButton(title: "Next") {
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
						question = .question2
					}
				}
				.padding(.bottom)
			} else {
				Text("Next")
					.font(.system(size: 20, weight: .semibold))
					.foregroundColor(.white)
					.frame(maxWidth: .infinity, minHeight: 60)
					.background(
						Color.init(hex: "#949494")
					)
					.clipShape(Capsule())
					.overlay(
						Capsule()
							.stroke(Color.init(hex: "#949494").opacity(0.6), lineWidth: 1.5)
					)
					.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
					.padding(.horizontal)
					.padding(.bottom)
			}
		}
	}
	
	func keyThemesView() -> some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				VStack {
					Text("What’s ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("the Vibe?")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Choose how you want to sound: charismatic, \nfunny, confident, chill or full-on flirt mode.")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack {
				Button {
					viewModel.keyThemes = .charismatic
				} label: {
					HStack() {
						Text("Charismatic")
							.foregroundStyle(viewModel.keyThemes == .charismatic ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.keyThemes == .charismatic ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.keyThemes = .funny
				} label: {
					HStack() {
						Text("Funny")
							.foregroundStyle(viewModel.keyThemes == .funny ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.keyThemes == .funny ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.keyThemes = .confident
				} label: {
					HStack() {
						Text("Confident")
							.foregroundStyle(viewModel.keyThemes == .confident ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.keyThemes == .confident ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.keyThemes = .cautious
				} label: {
					HStack() {
						Text("Cautious")
							.foregroundStyle(viewModel.keyThemes == .cautious ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.keyThemes == .cautious ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.keyThemes = .rizzGod
				} label: {
					HStack() {
						Text("Rizz God")
							.foregroundStyle(viewModel.keyThemes == .rizzGod ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.keyThemes == .rizzGod ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
			}
			.padding(.vertical)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			
			if !isSmalliPhone() {
				Spacer()
			}
			
			if viewModel.keyThemes != .empty {
				RoundedBlackButton(title: "Next") {
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
						question = .question3
					}
				}
				.padding(.bottom)
			} else {
				Text("Next")
					.font(.system(size: 20, weight: .semibold))
					.foregroundColor(.white)
					.frame(maxWidth: .infinity, minHeight: 60)
					.background(
						Color.init(hex: "#949494")
					)
					.clipShape(Capsule())
					.overlay(
						Capsule()
							.stroke(Color.init(hex: "#949494").opacity(0.6), lineWidth: 1.5)
					)
					.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
					.padding(.horizontal)
					.padding(.bottom)
			}
		}
	}
	
	func scenarioView() -> some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				VStack {
					Text("What’s ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("the Scenario?")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Tell us the situation: first message on Tinder, \nIG reply, or a date invite — we got you.")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack {
				Button {
					viewModel.scenario = .tinder
				} label: {
					HStack() {
						Text("First message on Tinder")
							.foregroundStyle(viewModel.scenario == .tinder ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.scenario == .tinder ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.scenario = .ig
				} label: {
					HStack() {
						Text("Reply to a girl on IG")
							.foregroundStyle(viewModel.scenario == .ig ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.scenario == .ig ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					viewModel.scenario = .ask
				} label: {
					HStack() {
						Text("How to ask someone out on a date")
							.foregroundStyle(viewModel.scenario == .ask ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(viewModel.scenario == .ask ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
			}
			.padding(.vertical)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			
			Spacer()
			
			if viewModel.scenario != .empty {
				RoundedBlackButton(title: "Next") {
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
						question = .question4
					}
				}
				.padding(.bottom)
			} else {
				Text("Next")
					.font(.system(size: 20, weight: .semibold))
					.foregroundColor(.white)
					.frame(maxWidth: .infinity, minHeight: 60)
					.background(
						Color.init(hex: "#949494")
					)
					.clipShape(Capsule())
					.overlay(
						Capsule()
							.stroke(Color.init(hex: "#949494").opacity(0.6), lineWidth: 1.5)
					)
					.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
					.padding(.horizontal)
					.padding(.bottom)
			}
		}
	}
	
	func addPhotoView() -> some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				VStack {
					Text("Add ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("History")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Want more context? Paste a bit of your convo \nand get spot-on replies.")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack(spacing: 15) {
				if viewModel.selectedImageDataList.isEmpty {
					Image(.addPhotoIcon)
				} else {
					HStack {
						ForEach(Array(viewModel.selectedImageDataList.enumerated()), id: \.offset) { index, data in
							if let uiImage = UIImage(data: data) {
								ZStack(alignment: .topTrailing) {
									Image(uiImage: uiImage)
										.resizable()
										.frame(width: 88, height: 88)
										.clipped()
										.cornerRadius(12)
									
									Button(action: {
										viewModel.selectedImageDataList.remove(at: index)
									}) {
										Image(.delete)
									}
									.offset(x: -6, y: 6)
								}
							}
						}
					}
				}
				
				Text(viewModel.selectedImageDataList.isEmpty ? viewModel.getAddImageText() : "Screenshot uploaded")
					.multilineTextAlignment(.center)
					.font(.interTightSemiBold(size: 20))
					.foregroundStyle(.black)
				
				Text(viewModel.selectedImageDataList.isEmpty ? "Click the button below to upload" : "Click the button below to upload more ")
					.font(.interTightRegular(size: 16))
					.foregroundStyle(.greyText)
				
				PhotosPicker(selection: $viewModel.selectedPhotoItems,
							 maxSelectionCount: 3 - viewModel.selectedImageDataList.count,
							 matching: .images,
							 photoLibrary: .shared()) {
					HStack {
						Image(.import)
						
						Text(viewModel.selectedImageDataList.isEmpty ? "Upload file(s)" : "Upload file again")
							.font(.system(size: 16, weight: .semibold))
							.foregroundColor(.white)
					}
					.frame(maxWidth: .infinity, minHeight: 48)
					.background(
						LinearGradient(
							gradient: Gradient(colors: [Color(white: 0.15), Color.black]),
							startPoint: .top,
							endPoint: .bottom
						)
					)
					.clipShape(Capsule())
					.overlay(
						Capsule()
							.stroke(Color.black.opacity(0.6), lineWidth: 1.5)
					)
					.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
					.padding(.horizontal, 32)
				}
				.padding(.top, 10)
			}
			.padding(.vertical, 25)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			.onChange(of: viewModel.selectedPhotoItems) { newItems in
				for item in newItems {
					guard viewModel.selectedImageDataList.count < 3 else { break }
					Task {
						if let data = try? await item.loadTransferable(type: Data.self),
						   let image = UIImage(data: data) {
							await MainActor.run {
								viewModel.selectedImageDataList.append(data)
								viewModel.selectedImages.append(image)
							}
						}
					}
				}
			}
			
			Spacer()
			
			RoundedBlackButton(title: "Generate") {
				viewModel.stateScreen = .messages
				
				if subscriptionManager.isSubscribed || generationManager.hasFreeGenerations || subscriptionManager.hasSingleGeneration {
					viewModel.generate()
				} else {
					flairAIViewModel.showPaywall.toggle()
				}
			}
			.padding(.bottom)
		}
	}
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
}

#Preview {
	GeneratingQuestionView(viewModel: GeneratingViewModel())
}
