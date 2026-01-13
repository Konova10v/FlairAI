//
//  CreateAccountView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

enum WelcomeCreateAccountStep {
	case welcome
	case create
}

enum CreateAccountStep {
	case gender
	case name
	case selectAge
	case keyThemes
}

enum Gender {
	case male
	case female
	case empty
	
	var promtGender: String {
		switch self {
			case .male:
				return "male"
			case .female:
				return "female"
			case .empty:
				return ""
		}
	}
}

enum Age {
	case under20
	case from20to25
	case from26to35
	case from36to45
	case from45
	case empty
}

enum KeyThemes {
	case charismatic
	case funny
	case confident
	case cautious
	case rizzGod
	case empty
	
	var promptStyle: String {
		switch self {
			case .charismatic: return "charismatic"
			case .funny: return "funny"
			case .confident: return "confident"
			case .cautious: return "cautious"
			case .rizzGod: return "rizz god"
			case .empty: return ""
		}
	}
}

extension KeyThemes {
	var apiValue: String {
		switch self {
			case .charismatic: return "charismatic"
			case .funny: return "funny"
			case .confident: return "confident"
			case .cautious: return "cautious"
			case .rizzGod: return "rizz god"
			case .empty: return ""
		}
	}
}

struct CreateAccountView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	
	@State var welcomeCreateAccountStep: WelcomeCreateAccountStep = .create
	
	@State var currentStep = 0
	let totalSteps = 4
	
	@State var createAccountStep: CreateAccountStep = .gender
	@State var gender: Gender = .empty
	@State var name: String = ""
	@State var age: Age = .empty
	@State var keyThemes: KeyThemes = .empty
	
    var body: some View {
		VStack {
			switch welcomeCreateAccountStep {
				case .welcome:
					VStack {
						Spacer()
						
						VStack(spacing: 25) {
							Text("First, Let’s \nCreate You a \nProfile")
								.foregroundStyle(.white)
								.font(.interTightSemiBold(size: SizeScreen().width / 6))
								.multilineTextAlignment(.center)
							
							Text("We’ll help craft killer lines and boost your charm in seconds.")
								.foregroundStyle(.white)
								.font(.interTightSemiBold(size: SizeScreen().width / 21))
								.multilineTextAlignment(.center)
						}
						
						Spacer()
						
						VStack {
							RoundedBlackButton(title: "Create My Profile") {
								welcomeCreateAccountStep = .create
							}
							
							Button {
								
							} label: {
								Text("Already have an account? ")
									.foregroundColor(.white)
									.font(.interTightRegular(size: 16))
								+ Text("Log in")
									.foregroundColor(.white)
									.font(.interTightSemiBold(size: 16))
							}
						}
					}
					.background(
						Image(.redBcg)
							.resizable()
							.ignoresSafeArea()
					)
				case .create:
					VStack(spacing: 20) {
						VStack(spacing: 20) {
							HStack {
								Button {
									switch createAccountStep {
										case .gender:
											welcomeCreateAccountStep = .welcome
										case .name:
											createAccountStep = .gender
										case .selectAge:
											createAccountStep = .name
										case .keyThemes:
											createAccountStep = .selectAge
									}
								} label: {
									Image(.backButton)
								}
								
								Spacer()
								
								if createAccountStep != .gender {
									Button {
										viewModel.screen = .interactiv
									} label: {
										Text("Skip")
											.foregroundColor(.accent)
											.font(.interTightSemiBold(size: 16))
									}
								}

							}
							.padding(.horizontal)
							.padding(.top)
							
							OnboardingProgressIndicator(totalSteps: totalSteps,
														currentStep: currentStep)
						}
						
						switch createAccountStep {
							case .gender:
								genderView()
							case .name:
								nameView()
							case .selectAge:
								selectAgeView()
							case .keyThemes:
								keyThemesView()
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
    }
	
	func genderView() -> some View {
		VStack {
			VStack(spacing: 20) {
				VStack {
					Text("What is ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("Your \nGender?")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Your texting style changes based pn gender \nand age")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack {
				Button {
					gender = .male
				} label: {
					HStack(spacing: 15) {
						Image(.maleIcon)
							.renderingMode(.template)
							.foregroundStyle(gender == .male ? Color.white : Color.accent)
						
						Text("Male")
							.foregroundStyle(gender == .male ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
						
						Spacer()
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(gender == .male ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					gender = .female
				} label: {
					HStack(spacing: 15) {
						Image(.femaleIcon)
							.renderingMode(.template)
							.foregroundStyle(gender == .female ? Color.white : Color.accent)
						
						Text("Female")
							.foregroundStyle(gender == .female ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
						
						Spacer()
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(gender == .female ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
			}
			.padding(.vertical)
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)
			
			Spacer()
			
			if gender != .empty {
				RoundedBlackButton(title: "Next") {
					createAccountStep = .name
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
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
	
	func nameView() -> some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				VStack {
					Text("What’s ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("Your Name?")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Enter your name or skip to the next question")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			TextField("Your name", text: $name)
				.padding(.horizontal, 20)
				.padding(.vertical, 16)
				.background(
					RoundedRectangle(cornerRadius: 20)
						.fill(Color.white)
						.shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
				)
				.font(.interTightRegular(size: 18))
				.foregroundColor(.black)
				.padding(.horizontal)
			
			Spacer()
			
			if !name.isEmpty {
				RoundedBlackButton(title: "Next") {
					createAccountStep = .selectAge
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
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
	
	func selectAgeView() -> some View {
		VStack(spacing: 30) {
			VStack(spacing: 20) {
				VStack {
					Text("Select ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("Your Age?")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Knowing your age helps us offer better \nguidance")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack {
				Button {
					age = .under20
				} label: {
					HStack() {
						Text("Under 20")
							.foregroundStyle(age == .under20 ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(age == .under20 ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					age = .from20to25
				} label: {
					HStack() {
						Text("20 to 25")
							.foregroundStyle(age == .from20to25 ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(age == .from20to25 ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					age = .from26to35
				} label: {
					HStack() {
						Text("26 to 35")
							.foregroundStyle(age == .from26to35 ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(age == .from26to35 ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					age = .from36to45
				} label: {
					HStack() {
						Text("36 to 45")
							.foregroundStyle(age == .from36to45 ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(age == .from36to45 ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					age = .from45
				} label: {
					HStack() {
						Text("45+")
							.foregroundStyle(age == .from45 ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(age == .from45 ? Color.accent : Color.superLightGrey)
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
			
			if age != .empty {
				RoundedBlackButton(title: "Next") {
					createAccountStep = .keyThemes
					if currentStep !=  totalSteps - 1 {
						currentStep += 1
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
					Text("Select ")
						.foregroundColor(.accent)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
					+ Text("Key Themes")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: SizeScreen().width / 12))
				}
				.multilineTextAlignment(.center)
				
				Text("Pick what vibe you’re going for — we’ll tailor \nyour lines to match your style.")
					.foregroundColor(.greyText)
					.font(.interTightRegular(size: 18))
					.multilineTextAlignment(.center)
			}
			
			VStack {
				Button {
					keyThemes = .charismatic
				} label: {
					HStack() {
						Text("Charismatic")
							.foregroundStyle(keyThemes == .charismatic ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(keyThemes == .charismatic ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					keyThemes = .funny
				} label: {
					HStack() {
						Text("Funny")
							.foregroundStyle(keyThemes == .funny ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(keyThemes == .funny ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					keyThemes = .confident
				} label: {
					HStack() {
						Text("Confident")
							.foregroundStyle(keyThemes == .confident ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(keyThemes == .confident ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					keyThemes = .cautious
				} label: {
					HStack() {
						Text("Cautious")
							.foregroundStyle(keyThemes == .cautious ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(keyThemes == .cautious ? Color.accent : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					keyThemes = .rizzGod
				} label: {
					HStack() {
						Text("Rizz God")
							.foregroundStyle(keyThemes == .rizzGod ? Color.white : Color.black)
							.font(.interTightMedium(size: 18))
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(keyThemes == .rizzGod ? Color.accent : Color.superLightGrey)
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
			
			if keyThemes != .empty {
				RoundedBlackButton(title: "Next") {
					viewModel.screen = .interactiv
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
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
}

#Preview {
    CreateAccountView()
		.environmentObject(FlairAIViewModel())
}
