//
//  QuestionView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 02.07.2025.
//

import SwiftUI

enum Questions {
	case question1
	case question2
	case question3
	case question4
	case question5
}

struct QuestionView: View {
	@ObservedObject var viewModel: InteractiveViewModel
	
	@State var currentStep = 0
	let totalSteps = 5
	
	@State var question: Questions = .question1
	
    var body: some View {
		VStack(spacing: 40) {
			VStack(spacing: 20) {
				HStack {
					Button {
						switch question {
							case .question1:
								question = .question1
							case .question2:
								question = .question1
							case .question3:
								question = .question2
							case .question4:
								question = .question3
							case .question5:
								question = .question4
						}
					} label: {
						Image(.backButton)
					}
					
					Spacer()
					
					Text("Question \(currentStep + 1) of 5")
						.padding(.trailing, 45)
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: 16))
					
					Spacer()
				}
				.padding(.horizontal)
				
				OnboardingProgressIndicator(totalSteps: totalSteps,
											currentStep: currentStep)
			}
			
			switch question {
				case .question1:
					VStack(spacing: 30) {
						Image(.interactiveIcon2)
							.resizable()
							.frame(width: SizeScreen().width / 3,
								   height: SizeScreen().width / 4)
						
						VStack {
							Text("Are you charismatic or just plain \nboring? ")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text("Let’s prove your messages.")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						.fixedSize(horizontal: false, vertical: true)
						.padding(.horizontal)
						
						PersonalitySlider(selectedIndex: $viewModel.positionOne,
										  leftName: "Charismatic",
										  leftSmile: "😎",
										  rightName: "Boring",
										  rightSmile: "🥱")
						
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						RoundedBlackButton(title: "Next") {
							if currentStep !=  totalSteps - 1 {
								currentStep += 1
								question = .question2
							}
						}
						.padding(.bottom)
					}
				case .question2:
					VStack(spacing: 30) {
						Image(.interactiveIcon4)
							.resizable()
							.frame(width: SizeScreen().width / 3,
								   height: SizeScreen().width / 4)
						
						VStack {
							Text("Are you the funny one or more \nserious? ")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text("Pick your vibe")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						.fixedSize(horizontal: false, vertical: true)
						.padding(.horizontal)
						
						PersonalitySlider(selectedIndex: $viewModel.positionTwo,
										  leftName: "Funny",
										  leftSmile: "😄",
										  rightName: "Serious",
										  rightSmile: "😏")
						
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						RoundedBlackButton(title: "Next") {
							if currentStep !=  totalSteps - 1 {
								currentStep += 1
								question = .question3
							}
						}
						.padding(.bottom)
					}
				case .question3:
					VStack(spacing: 30) {
						Image(.interactiveIcon5)
							.resizable()
							.frame(width: SizeScreen().width / 3,
								   height: SizeScreen().width / 4)
						
						VStack {
							Text("Are you confident or a bit shy? ")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text("Choose \nyour level")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						.fixedSize(horizontal: false, vertical: true)
						.padding(.horizontal)
						
						PersonalitySlider(selectedIndex: $viewModel.positionThree,
										  leftName: "Confident",
										  leftSmile: "😉",
										  rightName: "Shy",
										  rightSmile: "😳")
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						RoundedBlackButton(title: "Next") {
							if currentStep !=  totalSteps - 1 {
								currentStep += 1
								question = .question4
							}
						}
						.padding(.bottom)
					}
				case .question4:
					VStack(spacing: 30) {
						Image(.interactiveIcon6)
							.resizable()
							.frame(width: SizeScreen().width / 3,
								   height: SizeScreen().width / 4)
						
						VStack {
							Text("Playing it safe or going bold? ")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text("What’s \nyour style?")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						.fixedSize(horizontal: false, vertical: true)
						.padding(.horizontal)
						
						PersonalitySlider(selectedIndex: $viewModel.positionFour,
										  leftName: "Cautious",
										  leftSmile: "🤔",
										  rightName: "Bold",
										  rightSmile: "😵")
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						RoundedBlackButton(title: "Next") {
							if currentStep !=  totalSteps - 1 {
								currentStep += 1
								question = .question5
							}
						}
						.padding(.bottom)
					}
				case .question5:
					VStack(spacing: 30) {
						Image(.interactiveIcon7)
							.resizable()
							.frame(width: SizeScreen().width / 3,
								   height: SizeScreen().width / 4)
						
						VStack {
							Text("Playing it safe or going bold? ")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+ Text("What’s \nyour style?")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						}
						.multilineTextAlignment(.center)
						.fixedSize(horizontal: false, vertical: true)
						.padding(.horizontal)
						
						PersonalitySlider(selectedIndex: $viewModel.positionFive,
										  leftName: "Rizz God ",
										  leftSmile: "😋",
										  rightName: "Dry",
										  rightSmile: "🥶")
						
						if !isSmalliPhone() {
							Spacer()
						}
						
						RoundedBlackButton(title: "Next") {
							viewModel.interactiveState = .analiz
						}
						.padding(.bottom)
					}
			}
		}
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
    }
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
}

#Preview {
	QuestionView(viewModel: InteractiveViewModel())
}



struct PersonalitySlider: View {
	@Binding var selectedIndex: Int
	@State var leftName: String
	@State var leftSmile: String
	@State var rightName: String
	@State var rightSmile: String

	let barCount = 7
	let columnHeights: [CGFloat] = [160, 130, 90, 60, 90, 130, 160]

	var body: some View {
		VStack(spacing: -5) {
			
			// Верхние столбцы
			HStack(alignment: .bottom, spacing: 0) {
				ForEach(0..<barCount, id: \.self) { index in
					Spacer()
					RoundedRectangle(cornerRadius: 4)
						.fill(index == selectedIndex ? Color.accent : Color.gray.opacity(0.3))
						.frame(width: index == selectedIndex ? 8 : 5,
							   height: columnHeights[index])
						.animation(.easeInOut(duration: 0.2), value: selectedIndex)
					Spacer()
				}
			}
			.frame(height: isSmalliPhone() ? 140 : 160)
			.padding(.horizontal)

			// Слайдер
			GeometryReader { geo in
				ZStack {
					// Фоновая шкала
					Capsule()
						.fill(Color.gray.opacity(0.2))
						.frame(height: 20)

					// Активный бегунок
					let stepWidth = geo.size.width / CGFloat(barCount - 1)
					Circle()
						.fill(Color.red)
						.frame(width: 40, height: 40)
						.shadow(color: Color.red.opacity(0.3), radius: 10, x: 0, y: 4)
						.overlay(
							Image(systemName: "chevron.left.chevron.right")
								.foregroundColor(.white)
								.font(.system(size: 16, weight: .bold))
						)
						.position(x: stepWidth * CGFloat(selectedIndex), y: 25)
						.gesture(
							DragGesture()
								.onChanged { value in
									// Clamp drag position within bounds
									let clampedX = min(max(0, value.location.x), geo.size.width)
									// Вычисляем ближайший шаг
									let index = Int(round(clampedX / stepWidth))
									selectedIndex = index.clamped(to: 0...(barCount - 1))
								}
						)
						.animation(.easeInOut(duration: 0.2), value: selectedIndex)
				}
			}
			.frame(height: 50)
			.padding(.horizontal, 30)

			// Подписи
			HStack(spacing: -5) {
				Label {
					Text(leftName)
						.font(.interTightSemiBold(size: 16))
				} icon: {
					Text(leftSmile)
				}

				Spacer()

				Label {
					Text(rightName)
						.font(.interTightSemiBold(size: 16))
				} icon: {
					Text(rightSmile)
				}
			}
			.foregroundColor(.black)
			.padding(.horizontal, 30)
		}
		.padding(.vertical)
	}
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
}

// Расширение для clamped
extension Comparable {
	func clamped(to limits: ClosedRange<Self>) -> Self {
		return min(max(self, limits.lowerBound), limits.upperBound)
	}
}
