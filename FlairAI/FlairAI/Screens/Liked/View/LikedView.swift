//
//  LikedView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import SwiftUI

struct LikedView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@EnvironmentObject var likedStore: LikedMessagesStore
	
    var body: some View {
		ZStack {
			VStack {
				HStack {
					Button {
						flairAIViewModel.showMenu.toggle()
					} label: {
						Image(.menu)
					}
					
					Spacer()
					
					HStack {
						Image(.likeActive)
						
						Text("Liked")
							.font(.interTightMedium(size: 24))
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
				
				ScrollView {
					VStack(alignment: .leading, spacing: 10) {
						ForEach(likedStore.likedMessages, id: \.text) { line in
							MessageCardView(messageText: line.text)
						}
					}
				}
				.padding(.top)
				
				Spacer()
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.background(
				Image(.onboardingBkg)
					.resizable()
					.ignoresSafeArea()
			)
		}
		.navigationBarHidden(true)
    }
}

#Preview {
    LikedView()
}
