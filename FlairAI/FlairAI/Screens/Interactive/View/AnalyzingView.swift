//
//  AnalyzingView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 02.07.2025.
//

enum AnalyzingState {
	case analyz
	case result
}

import SwiftUI

struct AnalyzingView: View {
	@EnvironmentObject var flairAIviewModel: FlairAIViewModel
	
	@ObservedObject var viewModel: InteractiveViewModel
	
	@State var analyzingState: AnalyzingState = .result
	
	@State private var progress: CGFloat = 0.0
	
	@State private var progressProfile: CGFloat = 0.0
	@State private var progressGoals: CGFloat = 0.0
	@State private var progressResponses: CGFloat = 0.0
	
    var body: some View {
		VStack {
			switch analyzingState {
				case .analyz:
					VStack(spacing: 40) {
						Spacer()
						
						ZStack {
							Image(.subtract)
							
							GlowingCircularProgressView(progress: progress)
								.offset(y: -15)
								.offset(x: -42)
						}
						
						Text("Analyzing ")
							.foregroundColor(.accent)
							.font(.interTightSemiBold(size: SizeScreen().width / 12))
						+ Text("Your \nAnswers...")
							.foregroundColor(.black)
							.font(.interTightSemiBold(size: SizeScreen().width / 12))
						
						Spacer()
						
						HorizontalProgressView(title: "Setting up profile",
											   progress: $progressProfile)
						HorizontalProgressView(title: "Tailoring your goals",
											   progress: $progressGoals)
						HorizontalProgressView(title: "Personalizing your responses",
											   progress: $progressResponses)
						
						Spacer()
					}
					.multilineTextAlignment(.center)
					.frame(maxWidth: .infinity, maxHeight: .infinity)
					.background(
						Image(.onboardingBkg)
							.resizable()
							.ignoresSafeArea()
					)
					.onAppear {
						startProgressSequence()
					}
				case .result:
					VStack {
						Spacer()
						
						Text("Here ")
							.foregroundColor(.accent)
							.font(.interTightSemiBold(size: SizeScreen().width / 12))
						+ Text("Are Your \nHighlights")
							.foregroundColor(.black)
							.font(.interTightSemiBold(size: SizeScreen().width / 12))
						
						Spacer()
						
						RadarChartView(traits: viewModel.getResult())
						Spacer()
						
						RoundedBlackButton(title: "Continue") {
							flairAIviewModel.screen = .mainScreen
						}
						.padding(.bottom)
					}
					.multilineTextAlignment(.center)
					.frame(maxWidth: .infinity, maxHeight: .infinity)
					.background(
						Image(.onboardingBkg)
							.resizable()
							.ignoresSafeArea()
					)
			}
		}
    }
	
	func startProgressSequence() {
		let stepDuration = 2.0 // секунд на каждый шаг
		let updateInterval = 0.02
		var totalElapsed: CGFloat = 0.0

		// Прогресс общий
		Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { timer in
			DispatchQueue.main.async {
				if progress >= 1.0 {
					timer.invalidate()
				} else {
					totalElapsed += CGFloat(updateInterval)
					let totalDuration: CGFloat = stepDuration * 3
					progress = min(totalElapsed / totalDuration, 1.0)
				}
			}
		}

		animateProgress(binding: $progressProfile, duration: 2.0)

		DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
			animateProgress(binding: $progressGoals, duration: 2.0)
		}

		DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
			animateProgress(binding: $progressResponses, duration: 2.0)
		}
		
		DispatchQueue.main.asyncAfter(deadline: .now() + 8.0) {
			analyzingState = .result
		}
	}
	
	func animateProgress(binding: Binding<CGFloat>, duration: CGFloat) {
		let updateInterval = 0.02
		var elapsed: CGFloat = 0.0

		Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { timer in
			DispatchQueue.main.async {
				elapsed += updateInterval
				let progress = min(elapsed / duration, 1.0)
				binding.wrappedValue = progress
				
				if progress >= 1.0 {
					timer.invalidate()
				}
			}
		}
	}
}

#Preview {
	AnalyzingView(viewModel: InteractiveViewModel())
}

import SwiftUI

struct GlowingCircularProgressView: View {
	var progress: CGFloat // от 0 до 1

	var body: some View {
		ZStack {
			Circle()
				.stroke(Color.white.opacity(0.2), lineWidth: 10)

			Circle()
				.trim(from: 0, to: progress)
				.stroke(
					AngularGradient(
						gradient: Gradient(colors: [Color.white, .white]),
						center: .center
					),
					style: StrokeStyle(lineWidth: 10, lineCap: .round)
				)
				.shadow(color: .white.opacity(0.8), radius: 12, x: 0, y: 0)
				.rotationEffect(.degrees(-90)) // чтобы начиналось сверху
		}
		.frame(width: 50, height: 50)
	}
}


struct HorizontalProgressView: View {
	var title: String
	@Binding var progress: CGFloat // от 0 до 1

	var body: some View {
		VStack(alignment: .leading, spacing: 8) {
			HStack {
				Text(title)
					.font(.interTightMedium(size: 16))
					.foregroundColor(.black)

				Spacer()

				Text("\(Int(progress * 100))%")
					.font(.interTightSemiBold(size: 16))
					.foregroundColor(.black)
			}

			ZStack(alignment: .leading) {
				Capsule()
					.fill(Color.black.opacity(0.05))
					.frame(height: 12)

				Capsule()
					.fill(Color(.accent))
					.frame(width: UIScreen.main.bounds.width * 0.91 * progress, height: 12)
			}
		}
		.padding(.horizontal)
	}
}
