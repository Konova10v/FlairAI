//
//  RoundedBlackButton.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

struct RoundedBlackButton: View {
	var title: String
	var action: () -> Void

	var body: some View {
		Button(action: action) {
			Text(title)
				.font(.system(size: 20, weight: .semibold))
				.foregroundColor(.white)
				.frame(maxWidth: .infinity, minHeight: 60)
				.background(
					LinearGradient(
						gradient: Gradient(colors: [Color(white: 0.15), Color.black]),
						startPoint: .top,
						endPoint: .bottom
					)
				)
				.clipShape(Capsule())
				.overlay(
					Capsule()
						.stroke(Color.black.opacity(0.6), lineWidth: 1.5)
				)
				.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
		}
		.padding(.horizontal)
	}
}
