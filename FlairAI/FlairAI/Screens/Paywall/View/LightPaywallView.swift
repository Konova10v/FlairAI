//
//  LightPaywallView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 03.07.2025.
//

import SwiftUI

struct LightPaywallView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	
	@State var typeSubscribe: TypeSubscribe = .empty
	
	var body: some View {
		VStack(spacing: 20) {
			HStack(alignment: .top) {
				Spacer()
				
				Image(.paywallLogo)
					.alignmentGuide(.bottom) { d in d[VerticalAlignment.center] }
					.padding(.leading, 40)
					.padding(.top)

				Spacer()
				
				Button {
					flairAIViewModel.showPaywall.toggle()
				} label: {
					Image(.closeDark)
				}
			}
			.padding(.horizontal)
			
			Text("Upgrade ")
				.foregroundColor(.accent)
				.font(.interTightSemiBold(size: SizeScreen().width / 12))
			+ Text("to Premium")
				.foregroundColor(.black)
				.font(.interTightSemiBold(size: SizeScreen().width / 12))
			
			VStack(spacing: 15) {
				HStack {
					Image(.success)
					
					Text("Unlimited generations — flirt without limits.")
						.foregroundColor(.black)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Access exclusive, next-level scenarios.")
						.foregroundColor(.black)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Voice input & quick voice replies.")
						.foregroundColor(.black)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Mix different tones in one click.")
						.foregroundColor(.black)
						.font(.interTightMedium(size: 16))
				}
			}
			
			VStack {
				Button {
					typeSubscribe = .threeDays
				} label: {
					HStack(spacing: 15) {
						Text("Free")
							.foregroundStyle(typeSubscribe == .threeDays ? Color.white : Color.black)
							.font(.interTightSemiBold(size: typeSubscribe == .threeDays ? 18 : 16))
						
						Text("/per 3 days")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .threeDays ? .selectorOn : .selectorOffLight)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .threeDays ? Color.init(hex: "#131313") : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					typeSubscribe = .week
				} label: {
					HStack(spacing: 15) {
						Text("$5.00")
							.foregroundStyle(typeSubscribe == .week ? Color.white : Color.black)
							.font(.interTightSemiBold(size: typeSubscribe == .week ? 18 : 16))
						
						Text("/per week")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .week ? .selectorOn : .selectorOffLight)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .week ? Color.init(hex: "#131313") : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					typeSubscribe = .month
				} label: {
					HStack(spacing: 15) {
						Text("$22.00")
							.foregroundStyle(typeSubscribe == .month ? Color.white : Color.black)
							.font(.interTightSemiBold(size: typeSubscribe == .month ? 18 : 16))
						
						Text("/per month")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .month ? .selectorOn : .selectorOffLight)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .month ? Color.init(hex: "#131313") : Color.superLightGrey)
					.cornerRadius(16)
				}
				
				Button {
					typeSubscribe = .oneGeneration
				} label: {
					HStack(spacing: 15) {
						Text("$1.00")
							.foregroundStyle(typeSubscribe == .oneGeneration ? Color.white : Color.black)
							.font(.interTightSemiBold(size: typeSubscribe == .oneGeneration ? 18 : 16))
						
						Text("/per one generation")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .oneGeneration ? .selectorOn : .selectorOffLight)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .oneGeneration ? Color.init(hex: "#131313") : Color.superLightGrey)
					.cornerRadius(16)
				}
			}
			.padding()
			.frame(width: SizeScreen().width - 32)
			.background(Color.white)
			.cornerRadius(24)

			
			Button {
				
			} label: {
				VStack {
					Text("Try free for a 3 days")
						.font(.interTightSemiBold(size: 16))
						.foregroundColor(.white)
					
					Text("Cancel anytime")
						.font(.interTightMedium(size: 15))
						.foregroundColor(.white)
				}
				.frame(maxWidth: .infinity, minHeight: 60)
				.background(
					Color.accent
				)
				.clipShape(Capsule())
				.overlay(
					Capsule()
						.stroke(Color.accent.opacity(0.6), lineWidth: 1.5)
				)
				.shadow(color: Color.accent.opacity(0.3), radius: 2, x: 0, y: 2)
			}
			.padding(.horizontal)

			
			HStack {
				Button {
					if let url = URL(string: "https://sites.google.com/view/flairai-app/terms-of-use") {
						UIApplication.shared.open(url)
					}
				} label: {
					Text("Terms of Use")
						.foregroundStyle(.lightGray)
						.font(.interTightMedium(size: 14))
					
				}
				
				Spacer()
				
				Button {
					if let url = URL(string: "https://sites.google.com/view/flairai-app/support") {
						UIApplication.shared.open(url)
					}
				} label: {
					Text("Restore")
						.foregroundStyle(.lightGray)
						.font(.interTightMedium(size: 14))
					
				}
				
				Spacer()
				
				Button {
					if let url = URL(string: "https://sites.google.com/view/flairai-app/privacy-policy") {
						UIApplication.shared.open(url)
					}
				} label: {
					Text("Privacy Policy")
						.foregroundStyle(.lightGray)
						.font(.interTightMedium(size: 14))
					
				}
			}
			.padding(.horizontal)
			
			Spacer()
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(
			Image(.onboardingBkg)
				.resizable()
				.ignoresSafeArea()
		)
	}
}

#Preview {
    LightPaywallView()
}
