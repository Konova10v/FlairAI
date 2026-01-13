//
//  FlairAIApp.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI
import RevenueCat

@main
struct FlairAIApp: App {
	init() {
		Purchases.configure(withAPIKey: "appl_HVnqCAPCowyaxZsdlrbMgCHzJdP")
	}
	
    var body: some Scene {
        WindowGroup {
			FlairAIView()
				.environmentObject(FlairAIViewModel())
				.environmentObject(LikedMessagesStore())
				.environmentObject(SubscriptionManager())
				.environmentObject(GeneratingViewModel())
				.preferredColorScheme(.light)
        }
    }
}
