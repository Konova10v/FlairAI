//
//  OnboardingProgressIndicator.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

struct OnboardingProgressIndicator: View {
	var totalSteps: Int
	var currentStep: Int

	var body: some View {
		HStack(spacing: 16) {
			ForEach(0..<totalSteps, id: \.self) { index in
				Capsule()
					.fill(index <= currentStep ? Color.accent : Color.accent.opacity(0.2))
					.frame(height: 6)
					.frame(maxWidth: .infinity)
			}
		}
		.frame(width: SizeScreen().width - 32)
		.animation(.easeInOut(duration: 0.3), value: currentStep)
	}
}
