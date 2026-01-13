//
//  SettingsView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import SwiftUI

struct SettingsView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	
	@State private var notificationsEnabled = true
	@State private var selectedLanguage = "English"
	
	@State private var selectedAppearance: AppearanceMode = .system

	var body: some View {
		NavigationStack {
			VStack(spacing: 20) {
				HStack {
					Spacer()
					
					Text("Settings")
						.foregroundStyle(.black)
						.font(.interTightSemiBold(size: 18))
						.padding(.leading)
					
					Spacer()
					
					Button {
						viewModel.showSettings.toggle()
						viewModel.showMenu.toggle()
					} label: {
						Image(.delete)
					}
				}
				
				Divider()
				
				ScrollView(showsIndicators: false) {
					// ACCOUNT
					SectionView(title: "ACCOUNT") {
						HStack {
							HStack(spacing: 14) {
								Image(.transactionMinus)
								
								Text("Subscription")
									.foregroundStyle(.black)
									.font(.interTightMedium(size: 16))
							}
							
							Spacer()
							
							Text("Free")
								.foregroundColor(.greyText)
								.font(.interTightRegular(size: 16))
						}
						
						Divider()
							.padding(.leading, 40)
						
						Toggle(isOn: $notificationsEnabled) {
							HStack(spacing: 16) {
								Image(.notfication)
								
								Text("Notifications")
									.foregroundStyle(.black)
									.font(.interTightMedium(size: 16))
							}
						}
						.tint(.accent)
					}
					
					// PROGRAM
					SectionView(title: "PROGRAM") {
						Button {
							viewModel.showSettings.toggle()
							viewModel.openSelectLanguage.toggle()
						} label: {
							HStack {
								HStack(spacing: 16) {
									Image(.global)
									
									Text("Language")
										.foregroundStyle(.black)
										.font(.interTightMedium(size: 16))
								}
								
								Spacer()
								
								HStack {
									Text(selectedLanguage)
										.foregroundColor(.greyText)
										.font(.interTightRegular(size: 16))
									
									Image(.arrow)
								}
							}
						}
						
						HStack {
							HStack(spacing: 14) {
								Image(.sunMedium)
								
								Text("Appearance")
									.foregroundStyle(.black)
									.font(.interTightMedium(size: 16))
							}
							
							Spacer()
							
							Menu {
								ForEach(AppearanceMode.allCases) { mode in
									Button {
										selectedAppearance = mode
									} label: {
										Label(mode.rawValue, image: selectedAppearance == mode ? "checkmark" : "")
									}
								}
							} label: {
								HStack {
									Text(selectedAppearance.rawValue)
										.foregroundColor(.greyText)
										.font(.interTightRegular(size: 16))
									Image(.downMenu)
										.font(.system(size: 12))
										.foregroundColor(.gray)
								}
							}
						}
					}
					
					// ADDITIONAL INFORMATION
					SectionView(title: "ADDITIONAL INFORMATION") {
						HStack(spacing: 14) {
							Image(.circleHelp)
							
							Text("Help Centre")
								.foregroundStyle(.black)
								.font(.interTightMedium(size: 16))
							
							Spacer()
						}
						
						HStack(spacing: 14) {
							Image(.note)
							
							Text("Terms of Use")
								.foregroundStyle(.black)
								.font(.interTightMedium(size: 16))
							
							Spacer()
						}
						
						HStack(spacing: 14) {
							Image(.lock)
							
							Text("Confidentiality Policy")
								.foregroundStyle(.black)
								.font(.interTightMedium(size: 16))
							
							Spacer()
						}
					}
					
					Spacer()

					// Exit
					Button(action: {
						
					}) {
						HStack(spacing: 15) {
							Image(.logOut)
							
							Text("Exit")
								.foregroundStyle(.accent)
								.font(.interTightMedium(size: 16))
							
							Spacer()
						}
						.frame(maxWidth: .infinity)
						.padding(.horizontal, 18)
						.padding(.vertical, 17)
						.background(Color.accent.opacity(0.1))
						.cornerRadius(10)
					}
					.padding(.bottom)
					.padding(.top)
				}
			}
			.padding()
			.navigationBarTitleDisplayMode(.inline)
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.background(
				Image(.onboardingBkg)
					.resizable()
					.ignoresSafeArea()
			)
		}
	}
}

// MARK: - Section Container
struct SectionView<Content: View>: View {
	let title: String
	let content: Content

	init(title: String, @ViewBuilder content: () -> Content) {
		self.title = title
		self.content = content()
	}

	var body: some View {
		VStack(alignment: .leading, spacing: 10) {
			Text(title)
				.font(.interTightRegular(size: 13))
				.foregroundColor(.lightGray)
				.padding(.leading)
			
			VStack(spacing: 20) {
				content
			}
			.padding(.horizontal)
			.padding(.vertical, 20)
			.background(Color(.systemBackground))
			.cornerRadius(16)
			.shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
		}
	}
}

#Preview {
	SettingsView()
}


enum AppearanceMode: String, CaseIterable, Identifiable {
	case system = "System"
	case dark = "Dark"
	case light = "White"
	
	var id: String { self.rawValue }
}
