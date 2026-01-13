//
//  InteractiveViewModel.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import SwiftUI

class InteractiveViewModel: ObservableObject {
	@Published var interactiveState: InteractiveState = .onbording
	
	@Published var positionOne: Int = 3
	@Published var positionTwo: Int = 3
	@Published var positionThree: Int = 3
	@Published var positionFour: Int = 3
	@Published var positionFive: Int = 3
	
	func getResult() -> [Trait] {
		let traits = [
			Trait(name: "Charismatic", value: positionOne),
			Trait(name: "Funny", value: positionTwo),
			Trait(name: "Rizz God", value: positionFive),
			Trait(name: "Cautious", value: positionFour),
			Trait(name: "Confident", value: positionThree),
		]
		
		return traits
	}
}
