//
//  MessageHistoryItem.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 10.07.2025.
//

import Foundation

struct MessageHistoryItem: Identifiable, Codable {
	var id: UUID = UUID()
	let date: Date // точное время генерации
	var messages: [String]
}
