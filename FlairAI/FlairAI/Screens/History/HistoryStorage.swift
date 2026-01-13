//
//  HistoryStorage.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 10.07.2025.
//

import Foundation

class HistoryStorage {
	private let key = "message_history"

	func save(_ items: [MessageHistoryItem]) {
		if let data = try? JSONEncoder().encode(items) {
			UserDefaults.standard.set(data, forKey: key)
		}
	}
	
	func load() -> [MessageHistoryItem] {
		if let data = UserDefaults.standard.data(forKey: key),
		   let items = try? JSONDecoder().decode([MessageHistoryItem].self, from: data) {
			return items
		}
		return []
	}
	
	func addNewMessages(_ newMessages: [String]) {
		var allItems = load()
		let today = Calendar.current.startOfDay(for: Date())

		if let index = allItems.firstIndex(where: {
			Calendar.current.isDate($0.date, inSameDayAs: today)
		}) {
			// Append to existing
			allItems[index].messages.append(contentsOf: newMessages)
		} else {
			// Add new date section
			let newItem = MessageHistoryItem(date: Date(), messages: newMessages)
			allItems.insert(newItem, at: 0)
		}
		
		save(allItems)
	}
}
