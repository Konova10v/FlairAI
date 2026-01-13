//
//  OnboardingView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

struct OnboardingStepModel {
	let icon: Image
	let titleAccent: String
	let title: String
	let subtitleAccent: String
	let subtitle: String
	let image: Image
}

struct OnboardingView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	
	@State var currentStep = 0
	let totalSteps = 5

	@State var onboardingStep: [OnboardingStepModel] = [
		OnboardingStepModel(icon: Image(.step1Icon),
							titleAccent: "Describe ",
							title: "What You \nWant to Say",
							subtitleAccent: "Tell Flair AI the vibe  -",
							subtitle: "get 3–5 perfect messages instantly.",
							image: Image(.step1)),
		OnboardingStepModel(icon: Image(.step2Icon),
							titleAccent: "Make it ",
							title: "Personal",
							subtitleAccent: "Choose key themes ",
							subtitle: "and Flair will tailor messages to your mood.",
							image: Image(.step2)),
		OnboardingStepModel(icon: Image(.step3Icon),
							titleAccent: "Watch the Replies",
							title: "\nRoll In",
							subtitleAccent: "We craft 3–5 killer openers. ",
							subtitle: "Just pick your favorite.",
							image: Image(.step3)),
		OnboardingStepModel(icon: Image(.step4Icon),
							titleAccent: "More Styles,",
							title: "\nMore Wins",
							subtitleAccent: "Access exclusive scenarios, ",
							subtitle: "voice input and more tone options.",
							image: Image(.step4)),
	]
	
	@State private var showStep1 = false
	@State private var showStep2 = false
	@State private var showStep3 = false
	@State private var showButton = false

	var body: some View {
		VStack(spacing: 25) {
			OnboardingProgressIndicator(totalSteps: totalSteps,
										currentStep: currentStep)
			.padding(.top)

			switch currentStep {
				case 0, 1, 2, 3:
					VStack {
						onboardingStep[currentStep].icon
							.padding(.top, 50)
						
						Spacer()

						VStack {
							Text(onboardingStep[currentStep].titleAccent)
								.foregroundColor(.accent)
								.font(.interTightSemiBold(size: SizeScreen().width / 12))
							+ Text(onboardingStep[currentStep].title)
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: SizeScreen().width / 12))
						}
						.multilineTextAlignment(.center)

						VStack {
							Text(onboardingStep[currentStep].subtitleAccent)
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text(onboardingStep[currentStep].subtitle)
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						
						Spacer()
						
						switch currentStep {
							case 0:
								onboardingStep[currentStep].image
									.resizable()
									.scaledToFit()
									.frame(width: SizeScreen().width / 2,
										   height: SizeScreen().width / 2)
									.shadow(color: Color(hex: "#FF584E"), radius: 0, x: 0, y: 0)
							case 1:
								onboardingStep[currentStep].image
									.resizable()
									.scaledToFit()
									.frame(width: SizeScreen().width - 50,
										   height: SizeScreen().width - 100)
									.shadow(color: Color(hex: "#FF584E"), radius: 0, x: 0, y: 0)
							case 2:
								onboardingStep[currentStep].image
									.resizable()
									.frame(width: SizeScreen().width,
										   height: SizeScreen().width / 1.8)
									.shadow(color: Color(hex: "#FF584E"), radius: 0, x: 0, y: 0)
							case 3:
								onboardingStep[currentStep].image
									.resizable()
									.frame(width: SizeScreen().width,
										   height: SizeScreen().width / 1.8)
									.shadow(color: Color(hex: "#FF584E"), radius: 0, x: 0, y: 0)
							default:
								onboardingStep[currentStep].image
									.resizable()
									.scaledToFit()
									.shadow(color: Color(hex: "#FF584E"), radius: 0, x: 0, y: 0)
						}

						Spacer()
						
						RoundedBlackButton(title: "Next") {
							if currentStep <= onboardingStep.count - 1 {
								currentStep += 1
							}
						}
						.padding(.bottom)
					}
				default:
					VStack {
						Image(.step5Icon)
							.padding(.top)
						
						Spacer()
						
						VStack(alignment: .trailing, spacing: -20) {
							if showStep1 {
								Text("2.5X")
									.foregroundColor(.accent)
									.font(.interTightSemiBold(size: SizeScreen().width / 2.6))
							}
							
							if showStep2 {
								Text("More")
									.foregroundColor(.black)
									.font(.interTightSemiBold(size: SizeScreen().width / 5.1))
							}
							
							if showStep3 {
								Text("Matches")
									.foregroundColor(.black)
									.font(.interTightSemiBold(size: SizeScreen().width / 5.1))
							}
						}
						.animation(.easeOut(duration: 0.4), value: showStep1)
						.animation(.easeOut(duration: 0.4), value: showStep2)
						.animation(.easeOut(duration: 0.4), value: showStep3)
						
						Spacer()
						
						if showButton {
							RoundedBlackButton(title: "Start") {
								viewModel.screen = .createAccount
							}
							.animation(.easeInOut(duration: 0.4), value: showButton)
							.padding(.bottom)
						}
					}
					.onAppear {
						animateSequence()
					}
			}
		}
		.padding(.horizontal)
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
	}
	
	private func animateSequence() {
		DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
			showStep1 = true
		}
		DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
			showStep2 = true
		}
		DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
			showStep3 = true
		}
		DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
			showButton = true
		}
	}
}

#Preview {
    OnboardingView()
		.environmentObject(FlairAIViewModel())
}
