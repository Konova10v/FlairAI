//
//  DetailHistoryView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 04.07.2025.
//

import SwiftUI

struct DetailHistoryView: View {
	let items: MessageHistoryItem
	
	@Environment(\.dismiss) var dismiss
	
    var body: some View {
		VStack(spacing: 0) {
			HStack {
				Button {
					dismiss()
				} label: {
					Image(.backButton)
				}
				
				Spacer()
				
				Text(items.date.formatted(date: .abbreviated, time: .omitted))
					.font(.interTightSemiBold(size: 18))
					.padding(.trailing, 50)
				
				Spacer()
			}
			.padding(.horizontal)
			
			ScrollView {
				VStack(alignment: .leading, spacing: 10) {
					ForEach(items.messages, id: \.self) { item in
						MessageCardView(messageText: item)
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
		.navigationBarHidden(true)
    }
}

struct MessageCardView: View {
	@State var messageText: String
	@EnvironmentObject var likedStore: LikedMessagesStore
	
	var body: some View {
		VStack(alignment: .leading, spacing: 16) {
			// Текст сообщения
			Text(messageText)
				.font(.interTightMedium(size: 16))
				.foregroundColor(.black)
				.multilineTextAlignment(.leading)

			// Кнопки действий
			HStack(spacing: 14) {
				// Копировать
				Button {
					UIPasteboard.general.string = messageText
				} label: {
					Image(.copy)
				}

				// Дизлайк = удалить из избранного
				Button {
					if likedStore.isLiked(messageText) {
						likedStore.removeLike(messageText)
					}
				} label: {
					Image(.dislike)
				}

				// Лайк
				Button {
					likedStore.toggleLike(messageText)
				} label: {
					Image(systemName: likedStore.isLiked(messageText) ? "heart.fill" : "heart")
						.foregroundColor(likedStore.isLiked(messageText) ? .red : .gray)
				}

				// Редактировать (если нужно — добавим потом)
				Button {
					// edit action
				} label: {
					Image(.edit)
				}
			}
			.foregroundColor(.gray)
		}
		.padding()
		.background(Color.white)
		.clipShape(CustomRoundedCorners(radius: 16, corners: [.topRight, .bottomLeft, .bottomRight]))
		.shadow(color: .black.opacity(0.03), radius: 4, x: 0, y: 2)
		.padding(.horizontal)
	}
}

struct CustomRoundedCorners: Shape {
	var radius: CGFloat = 12
	var corners: UIRectCorner = .allCorners
	
	func path(in rect: CGRect) -> Path {
		let path = UIBezierPath(
			roundedRect: rect,
			byRoundingCorners: corners,
			cornerRadii: CGSize(width: radius, height: radius)
		)
		return Path(path.cgPath)
	}
}
