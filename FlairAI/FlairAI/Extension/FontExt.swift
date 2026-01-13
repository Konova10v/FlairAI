//
//  FontExt.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 01.07.2025.
//

import SwiftUI

extension Font {
	static func interTightSemiBold(size: CGFloat) -> Font {
		return Font.custom("InterTight-SemiBold", size: size)
	}
	
	static func interTightRegular(size: CGFloat) -> Font {
		return Font.custom("InterTight-Regular", size: size)
	}
	
	static func interTightMedium(size: CGFloat) -> Font {
		return Font.custom("InterTight-Medium", size: size)
	}
	
	static func interTightMediumItalic(size: CGFloat) -> Font {
		return Font.custom("InterTight-MediumItalic", size: size)
	}
}
