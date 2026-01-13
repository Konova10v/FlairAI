//
//  HistoryViewModel.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 10.07.2025.
//

import Foundation

class HistoryViewModel: ObservableObject {
	@Published var items: [MessageHistoryItem] = []
	
	private let storage = HistoryStorage()

	init() {
		items = storage.load()
	}

	func reload() {
		items = storage.load()
	}
}
