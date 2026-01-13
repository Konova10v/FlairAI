//
//  SideMenuView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 04.07.2025.
//

import SwiftUI

// MARK: - SideMenu Model
struct SideMenuItem: Identifiable {
	let id = UUID()
	let icon: Image
	let title: String
	let view: AnyView
	let action: () -> Void
}

// MARK: - SideMenu View
struct SideMenuView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	@EnvironmentObject var subscriptionManager: SubscriptionManager
	@EnvironmentObject var generationViewModel: GeneratingViewModel
	
	@Binding var isVisible: Bool
	let menuItems: [SideMenuItem]

	var body: some View {
		ZStack(alignment: .leading) {
			Color.black.opacity(isVisible ? 0.3 : 0)
				.ignoresSafeArea()
				.onTapGesture {
					withAnimation {
						isVisible = false
					}
				}

			VStack(alignment: .leading, spacing: 24) {
				// Top Icon
				Button {
					viewModel.showSettings = false
					viewModel.openSelectLanguage = false
					viewModel.showPaywall = false
					viewModel.showReferalView = false
					viewModel.showLiked = false
					viewModel.showHistory = false
					viewModel.showMenu = false
					
					viewModel.screen = .mainScreen
					generationViewModel.stateScreen = .welcome
					
				} label: {
					HStack(spacing: 16) {
						Image(.subtract)
							.resizable()
							.frame(width: 24, height: 16.8)
						
						Text("Flair AI")
							.foregroundStyle(.black)
							.font(.interTightMedium(size: 16))
						
						Spacer()
					}
					.padding(.vertical)
					.padding(.horizontal, 10)
					.frame(width: 280 - 32)
					.background(Color.superLightGrey)
					.cornerRadius(12)
					.offset(x: -9)
				}

				// Menu items
				ForEach(menuItems) { item in
					Button {
						item.action()
					} label: {
						HStack(spacing: 16) {
							item.icon
								.font(.system(size: 18))
								.foregroundColor(.black)
							Text(item.title)
								.foregroundStyle(.black)
								.font(.interTightMedium(size: 16))
						}
					}
				}
				
				Spacer()

				if !subscriptionManager.isSubscribed {
					// Premium
					Button(action: {
						viewModel.showMenu.toggle()
						viewModel.showPaywall.toggle()
					}) {
						HStack {
							Image(.crown)
							
							Text("Upgrade to Premium")
								.foregroundStyle(.white)
							
							Spacer()
							
							Image(.arrowRight)
							
						}
						.padding(.vertical)
						.padding(.horizontal, 10)
						.background(
							LinearGradient(colors: [.black.opacity(0.9), .black], startPoint: .top, endPoint: .bottom)
						)
						.foregroundColor(.white)
						.cornerRadius(16)
					}
				}

				// Invite
				Button(action: {
					viewModel.showMenu.toggle()
					viewModel.showReferalView.toggle()
				}) {
					HStack(alignment: .top) {
						Image(.heart)
						
						VStack(alignment: .leading, spacing: 2) {
							Text("Get $40")
								.foregroundStyle(.black)
								.font(.interTightMedium(size: 15))
							Text("Invite 2 friends, get 1 year free")
								.font(.interTightRegular(size: 14))
								.foregroundColor(.greyText)
								.lineLimit(1)
						}
						Spacer()
						Image(.arrow)
					}
					.padding(.vertical)
					.padding(.horizontal, 10)
					.background(
						Color.init(hex: "efefef")
					)
					.foregroundColor(.white)
					.cornerRadius(16)
				}

				// Settings & User
				Divider()
				Button {
					viewModel.showMenu.toggle()
					viewModel.showSettings.toggle()
				} label: {
					HStack {
						Image(.setting)
						Text("Settings")
							.foregroundStyle(.black)
							.font(.interTightMedium(size: 16))
					}
					.padding(.horizontal, 5)
				}
			}
			.padding()
			.frame(width: 280)
			.background(Color.white)
			.offset(x: isVisible ? 0 : -300)
			.animation(.easeInOut, value: isVisible)
		}
		.sheet(isPresented: $viewModel.showSettings) {
			SettingsView()
		}
	}
}

