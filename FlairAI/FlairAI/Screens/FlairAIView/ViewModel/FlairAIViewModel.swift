//
//  FlairAIViewModel.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import Foundation
import SwiftUI

enum Screens {
	case onbording
	case createAccount
	case interactiv
	case mainScreen
}

class FlairAIViewModel: ObservableObject {
	@Published var screen: Screens = .onbording
	@Published var showMenu = false
	@AppStorage("onboardingShown") private var onboardingShown: Bool = false
	
	@Published var showSettings: Bool = false
	@Published var openSelectLanguage: Bool = false
	@Published var showPaywall: Bool = false
	@Published var showReferalView: Bool = false
	@Published var showLiked: Bool = false
	@Published var showHistory: Bool = false
	
	init() {
		if onboardingShown {
			screen = .mainScreen
		} else {
			screen = .onbording
			onboardingShown = true
		}
	}
}
