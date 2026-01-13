//
//  RadarChartView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import SwiftUI

struct Trait: Identifiable {
	let id = UUID()
	let name: String
	let value: Int // от 0 до 6
}

struct RadarChartView: View {
	let traits: [Trait] // Должно быть 5 элементов
	
	private var normalizedValues: [CGFloat] {
		traits.map { CGFloat($0.value) / 6.0 } // Нормализация от 0 до 1
	}
	
	var body: some View {
		ZStack {
			// Сетка
			ForEach(1...3, id: \.self) { i in
				PolygonShape(sides: traits.count, scale: CGFloat(i) / 3.0)
					.stroke(Color.black.opacity(0.1), lineWidth: 1)
			}
			
			// Основной залитый график
			PolygonShape(values: normalizedValues)
				.fill(Color.accent.opacity(0.25))
			
			// Контур
			PolygonShape(values: normalizedValues)
				.stroke(Color.accent, lineWidth: 2)
			
			// Подписи
			ForEach(Array(traits.enumerated()), id: \.1.id) { i, trait in
				let angle = Angle(degrees: Double(i) / Double(traits.count) * 360 - 90)
				let radius: CGFloat = 110
				let labelOffset: CGFloat = 20
				
				VStack(spacing: 4) {
					Text(trait.name)
						.font(.interTightSemiBold(size: 16))
						.foregroundColor(.black)
					Text("\(Int(CGFloat(trait.value) / 6.0 * 100))%")
						.font(.interTightSemiBold(size: 16))
						.foregroundColor(.accent)
				}
				.position(
					x: cos(angle.radians) * (radius + labelOffset) + 130,
					y: sin(angle.radians) * (radius + labelOffset) + 130
				)
			}
		}
		.frame(width: 260, height: 260)
	}
}

struct PolygonShape: Shape {
	var values: [CGFloat]?
	let sides: Int
	var scale: CGFloat = 1.0
	
	init(sides: Int, scale: CGFloat = 1.0) {
		self.sides = sides
		self.scale = scale
		self.values = nil
	}
	
	init(values: [CGFloat]) {
		self.values = values
		self.sides = values.count
	}
	
	func path(in rect: CGRect) -> Path {
		let center = CGPoint(x: rect.midX, y: rect.midY)
		let radius = min(rect.width, rect.height) / 2 * 0.75
		
		var path = Path()
		
		for i in 0..<sides {
			let angle = 2 * .pi * CGFloat(i) / CGFloat(sides) - .pi / 2
			let valueScale = values?[i] ?? scale
			let point = CGPoint(
				x: center.x + cos(angle) * radius * valueScale,
				y: center.y + sin(angle) * radius * valueScale
			)
			if i == 0 {
				path.move(to: point)
			} else {
				path.addLine(to: point)
			}
		}
		
		path.closeSubpath()
		return path
	}
}

struct RadarChartDemo: View {
	let traits = [
		Trait(name: "Charismatic", value: 6),
		Trait(name: "Funny", value: 4),
		Trait(name: "Rizz God", value: 2),
		Trait(name: "Cautious", value: 4),
		Trait(name: "Confident", value: 4),
	]
	
	var body: some View {
		RadarChartView(traits: traits)
	}
}


#Preview {
	RadarChartDemo()
}
