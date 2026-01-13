//
//  HistoryScreen.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 04.07.2025.
//

import SwiftUI

struct HistoryScreen: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@StateObject private var viewModel = HistoryViewModel()
	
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
						Image(.subtract)
							.resizable()
							.frame(width: 36.8, height: 25.8)
						
						Text("History")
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
					VStack(spacing: 0) {
						ForEach(Array(viewModel.items.enumerated()), id: \.element.id) { index, row in
							NavigationLink {
								DetailHistoryView(items: row)
							} label: {
								HStack {
									VStack(alignment: .leading, spacing: 10) {
										Text(row.date.formatted(date: .abbreviated, time: .omitted)) // только дата
											.font(.interTightMedium(size: 16))
											.foregroundColor(.black)

										Text(row.date.formatted(date: .omitted, time: .shortened)) // только время
											.font(.interTightRegular(size: 14))
											.foregroundColor(.lightGray)
									}

									Spacer()

									Image(.arrow)
								}
								.padding()
							}

							// Добавляем Divider, если это не последний элемент
							if index < viewModel.items.count - 1 {
								Divider()
									.padding(.horizontal)
							}
						}
					}
					.background(Color.white)
					.cornerRadius(10)
					.padding()
					.shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 4)
				}
				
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
    HistoryScreen()
}
