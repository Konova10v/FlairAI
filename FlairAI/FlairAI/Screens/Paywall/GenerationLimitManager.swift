//
//  GenerationLimitManager.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 30.07.2025.
//

import Foundation
import SwiftUI

final class GenerationLimitManager: ObservableObject {
	@AppStorage("freeGenerationCount") private var freeGenerationCount: Int = 0
	private let maxFreeGenerations = 3

	var hasFreeGenerations: Bool {
		return freeGenerationCount < maxFreeGenerations
	}

	func useFreeGeneration() {
		if hasFreeGenerations {
			freeGenerationCount += 1
		}
	}

	func resetFreeGenerations() {
		freeGenerationCount = 0
	}

	var remainingFreeGenerations: Int {
		return maxFreeGenerations - freeGenerationCount
	}
}
