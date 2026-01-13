//
//  ContentView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

struct FlairAIView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	
    var body: some View {
		NavigationView {
			ZStack {
				VStack {
					switch viewModel.screen {
						case .onbording:
							OnboardingView()
						case .createAccount:
							CreateAccountView()
						case .interactiv:
							InteractiveView()
						case .mainScreen:
							GeneratingView()
					}
				}
				
				if viewModel.showLiked {
					LikedView()
				}
				
				if viewModel.showHistory {
					HistoryScreen()
				}
				
				if viewModel.showPaywall {
					DarkPaywallView()
				}
				
				if viewModel.showReferalView {
					ReferalView()
				}
				
				if viewModel.openSelectLanguage {
					LanguageSelectionView()
				}
				
				SideMenuView(isVisible: $viewModel.showMenu, menuItems: [
					SideMenuItem(icon: Image(.liked), title: "Liked", view: AnyView(LikedView())) {
						viewModel.showSettings = false
						viewModel.openSelectLanguage = false
						viewModel.showPaywall = false
						viewModel.showReferalView = false
						viewModel.showLiked = false
						viewModel.showHistory = false
						
						viewModel.showMenu.toggle()
						viewModel.showLiked.toggle()
					},
					SideMenuItem(icon: Image(.clock), title: "History", view: AnyView(HistoryScreen())) {
						viewModel.showSettings = false
						viewModel.openSelectLanguage = false
						viewModel.showPaywall = false
						viewModel.showReferalView = false
						viewModel.showLiked = false
						viewModel.showHistory = false
						
						viewModel.showMenu.toggle()
						viewModel.showHistory.toggle()
					},
				])
			}
		}
    }
}

#Preview {
	FlairAIView()
		.environmentObject(FlairAIViewModel())
}
