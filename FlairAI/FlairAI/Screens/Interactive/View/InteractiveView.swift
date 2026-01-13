//
//  InteractiveView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

enum InteractiveStepScreen {
	case welcome
	case analyzing
	case yourMeessages
	case personalize
}

enum InteractiveState {
	case onbording
	case questions
	case analiz
}

struct InteractiveView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@ObservedObject var viewModel: InteractiveViewModel = InteractiveViewModel()
	
	@State var interactivStep: InteractiveStepScreen = .welcome
	
    var body: some View {
		VStack {
			switch viewModel.interactiveState {
				case .onbording:
					VStack(spacing: 30) {
						HStack {
							Spacer()
							
							if interactivStep != .personalize {
								Button {
									flairAIViewModel.screen = .mainScreen
								} label: {
									Text("Skip")
										.foregroundColor(.accent)
										.font(.interTightSemiBold(size: 16))
								}
							}
						}
						.padding(.horizontal)
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						switch interactivStep {
							case .welcome:
								welcomeView()
							case .analyzing:
								analyzingView()
							case .yourMeessages:
								yourMeessagesView()
							case .personalize:
								personalizeView()
						}
					}
					.frame(maxWidth: .infinity, maxHeight: .infinity)
					.background(
						Image(.onboardingBkg)
							.resizable()
							.ignoresSafeArea()
					)
				case .questions:
					QuestionView(viewModel: viewModel)
				case .analiz:
					AnalyzingView(viewModel: viewModel)
			}
		}
    }
	
	func welcomeView() -> some View {
		VStack(spacing: 20) {
			Image(.interactiveIcon1)
				.resizable()
				.frame(width: SizeScreen().width / 3,
					   height: SizeScreen().width / 4)
			
			VStack {
				Text("See How Flair AI")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				+ Text("\nUpgrades Your Chats")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
			}
			.multilineTextAlignment(.center)
			.fixedSize(horizontal: false, vertical: true)
			
			VStack {
				Text("We turn any bio or ")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: 20))
				+ Text("convo screenshot into smooth, winning lines")
					.foregroundColor(.black)
					.font(.interTightRegular(size: 20))
			}
			.multilineTextAlignment(.center)
			.fixedSize(horizontal: false, vertical: true)
			
			VStack(alignment: .leading) {
				Image(.container)
					.resizable()
					.frame(width: SizeScreen().width - 64,
						   height: SizeScreen().width / 3)
					.scaledToFit()
				
				Text("Olivia, ")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: 20))
				+ Text("24")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: 20))
				
				Text("Sunsets, good coffee and laughing until it hurts \n— that’s my vibe!")
					.foregroundColor(.greyText)
					.font(.interTightMediumItalic(size: 14))
					.fixedSize(horizontal: false, vertical: true)
			}
			.padding(.vertical)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			
			if !isSmalliPhone() {
				Spacer()
			}
			
			RoundedBlackButton(title: "Generate Messages") {
				interactivStep = .analyzing
			}
			.padding(.bottom)
		}
	}
	
	func analyzingView() -> some View {
		VStack(spacing: 20) {
			Image(.interactiveIcon2)
				.resizable()
				.frame(width: SizeScreen().width / 3,
					   height: SizeScreen().width / 4)
			
			VStack {
				Text("Analyzing ")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				+ Text("Input Data")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
			}
			.multilineTextAlignment(.center)
			.fixedSize(horizontal: false, vertical: true)
			
			Text("Weʼre generating messages...")
				.foregroundColor(.black)
				.font(.interTightSemiBold(size: 20))
				.multilineTextAlignment(.center)
				.fixedSize(horizontal: false, vertical: true)
			
			Image(.analyzingContainer)
				.resizable()
			
			Spacer()
		}
		.onAppear {
			DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
				interactivStep = .yourMeessages
			}
		}
	}
	
	func yourMeessagesView() -> some View {
		VStack(spacing: 40) {
			VStack {
				Image(.interactiveIcon3)
				
				Text("Your Meessages ")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				+ Text("Are Ready")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
			}
			.multilineTextAlignment(.center)
			
			Image(.step3)
				.resizable()
				.frame(width: SizeScreen().width, height: SizeScreen().width / 1.8)
			
			Spacer()
			
			RoundedBlackButton(title: "Let’s Personalize ") {
				interactivStep = .personalize
			}
			.padding(.bottom)
		}
	}
	
	func personalizeView() -> some View {
		VStack(spacing: 40) {
			VStack(spacing: 20) {
				VStack {
					Image(.interactiveIcon1)
						.resizable()
						.frame(width: SizeScreen().width / 3,
							   height: SizeScreen().width / 4)
					
					Text("Now, ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("Let’s \nPersonalize Flair AI for You")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				.padding(.horizontal)
				
				VStack {
					Text("Guaranteed to 2X your replies with ")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: 20))
					+ Text("messages tailored to your unique vibe.")
						.foregroundColor(.black)
						.font(.interTightRegular(size: 20))
				}
				.multilineTextAlignment(.center)
				.fixedSize(horizontal: false, vertical: true)
				.padding(.horizontal)
			}
			
			Spacer()
			
			RoundedBlackButton(title: "Continue") {
				viewModel.interactiveState = .questions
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
    InteractiveView()
}
