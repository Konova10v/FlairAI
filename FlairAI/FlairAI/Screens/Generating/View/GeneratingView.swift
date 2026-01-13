//
//  GeneratingView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import SwiftUI

enum GenerationState {
	case welcome
	case question
	case messages
}

struct GeneratingView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@EnvironmentObject var viewModel: GeneratingViewModel
	@StateObject var generationManager = GenerationLimitManager()
	
    var body: some View {
		ZStack {
			VStack {
				switch viewModel.stateScreen {
					case .welcome:
						welcomeView()
					case .question:
						GeneratingQuestionView(viewModel: viewModel)
					case .messages:
						GenerationMessagesView(viewModel: viewModel)
				}
			}
		}
    }
	
	func welcomeView() -> some View {
		VStack {
			HStack {
				Button {
					flairAIViewModel.showMenu.toggle()
				} label: {
					Image(.menu)
				}
				
				Spacer()
				
				HStack {
					Image(.subtract)
						.resizable()
						.frame(width: 36.8, height: 25.8)
					
					Text("flair AI")
						.font(.interTightSemiBold(size: 24))
				}
				.padding(.trailing)
				
				Spacer()
				
				Button {
					flairAIViewModel.showPaywall.toggle()
				} label: {
					Image(.premium)
				}
			}
			.padding(.horizontal)
			
			Spacer()
			
			Button {
				viewModel.stateScreen = .question
			} label: {
				Image(.tapGenerating)
					.resizable()
					.frame(width: SizeScreen().width / 1.5,
						   height: SizeScreen().width / 1.5)
			}
			
			Spacer()
			
			if generationManager.hasFreeGenerations {
				Button {
					viewModel.stateScreen = .question
				} label: {
					VStack {
						Text("\(generationManager.remainingFreeGenerations) free generate ")
							.foregroundColor(.black)
							.font(.interTightSemiBold(size: 16))
						+ Text("left")
							.foregroundColor(.black)
							.font(.interTightRegular(size: 16))
					}
					.frame(maxWidth: .infinity, minHeight: 60)
					.background(
						Color.white
					)
					.clipShape(Capsule())
					.shadow(color: Color.white.opacity(0.3),
							radius: 2,
							x: 0,
							y: 2)
				}
				.padding(.horizontal)
				.padding(.bottom)
			}
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
	}
}

#Preview {
    GeneratingView()
}
