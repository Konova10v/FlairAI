//
//  PickupLike.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 10.07.2025.
//

import Foundation

struct PickupLine: Codable, Identifiable, Equatable {
	let id: UUID
	let text: String

	init(text: String) {
		self.id = UUID()
		self.text = text
	}
}
