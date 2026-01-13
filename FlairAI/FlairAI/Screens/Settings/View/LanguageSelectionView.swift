//
//  LanguageSelectionView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import SwiftUI

struct Language: Identifiable, Equatable {
	let id = UUID()
	let name: String
	let nativeName: String
}

struct LanguageSelectionView: View {
	@EnvironmentObject var viewModel: FlairAIViewModel
	
	@State private var selectedLanguage: Language = Language(name: "English", nativeName: "English")
	@State private var searchText: String = ""
	
	let allLanguages = [
		Language(name: "English", nativeName: "English"),
		Language(name: "Russian", nativeName: "Русский"),
		Language(name: "Ukrainian", nativeName: "Українська"),
		Language(name: "Polish", nativeName: "Polski")
	]
	
	var filteredLanguages: [Language] {
		if searchText.isEmpty {
			return allLanguages
		} else {
			return allLanguages.filter {
				$0.name.localizedCaseInsensitiveContains(searchText) ||
				$0.nativeName.localizedCaseInsensitiveContains(searchText)
			}
		}
	}
	
	var body: some View {
		VStack(spacing: 20) {
			HStack {
				Button {
					viewModel.openSelectLanguage.toggle()
					viewModel.showSettings.toggle()
				} label: {
					Image(.backButton)
				}

				Spacer()
				
				Text("Language")
					.foregroundStyle(.black)
					.font(.interTightSemiBold(size: 18))
					.padding(.trailing, 50)
				
				Spacer()
			}
			.padding(.horizontal)
			
			// Search Bar
			HStack {
				Image(.searchGlyph)
				
				TextField("Search", text: $searchText)
					.foregroundColor(.lightGray)
			}
			.padding(10)
			.background(Color(.systemGray6))
			.cornerRadius(10)
			.padding(.horizontal)

			// Language List
			List {
				ForEach(filteredLanguages) { language in
					Button(action: {
						selectedLanguage = language
					}) {
						HStack {
							VStack(alignment: .leading) {
								Text(language.name)
									.foregroundStyle(.black)
									.font(.interTightMedium(size: 16))
								
								Text(language.nativeName)
									.foregroundStyle(.lightGray)
									.font(.interTightRegular(size: 14))
							}
							
							Spacer()
							
							if language == selectedLanguage {
								Image(.checkmark)
							}
						}
						.padding(.vertical, 5)
						.frame(maxWidth: .infinity, alignment: .leading)
						.contentShape(Rectangle())
					}
					.buttonStyle(PlainButtonStyle())
				}
			}
			.listStyle(.plain)
			.padding(.horizontal)
			.cornerRadius(10)
		}
		.navigationBarHidden(true)
		.navigationBarTitleDisplayMode(.inline)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
	}
}

#Preview {
	NavigationView {
		LanguageSelectionView()
	}
}

