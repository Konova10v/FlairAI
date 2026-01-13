//
//  DarkPaywallView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 02.07.2025.
//

import SwiftUI
import RevenueCat

enum TypeSubscribe {
	case threeDays
	case week
	case month
	case oneGeneration
	case empty
}

struct DarkPaywallView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@EnvironmentObject var generationLimitManager: GenerationLimitManager
	@EnvironmentObject var subscriptionManager: SubscriptionManager
	
	@State var typeSubscribe: TypeSubscribe = .empty
	
	@State private var showCloseButton = false
	
	@State private var weeklyPackage: Package?
	@State private var monthlyPackage: Package?
	@State private var lifetimePackage: Package?
	@State private var trialPackage: Package?
	@State private var loading = true
	@State private var error: String?
	
	@AppStorage("hasUsedTrial") private var hasUsedTrial: Bool = false
	
	var body: some View {
		VStack(spacing: isSmalliPhone() ? 15 : 20) {
			HStack(alignment: .top) {
				Spacer()
				
				Image(.paywallLogo)
					.resizable()
					.frame(width: SizeScreen().width / 1.8,
						   height: SizeScreen().width / 8)
					.alignmentGuide(.bottom) { d in d[VerticalAlignment.center] }
					.padding(.leading, 40)
					.padding(.top)
				
				Spacer()
				
				Button {
					flairAIViewModel.showPaywall.toggle()
				} label: {
					Image(.closeDark)
				}
				.opacity(showCloseButton ? 1 : 0)
				.allowsHitTesting(showCloseButton)
			}
			.padding(.horizontal)
			
			Text("Upgrade ")
				.foregroundColor(.accent)
				.font(.interTightSemiBold(size: SizeScreen().width / 12))
			+ Text("to Premium")
				.foregroundColor(.white)
				.font(.interTightSemiBold(size: SizeScreen().width / 12))
			
			VStack(spacing: isSmalliPhone() ? 10 : 15) {
				HStack {
					Image(.success)
					
					Text("Unlimited generations — flirt without limits.")
						.foregroundColor(.white)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Access exclusive, next-level scenarios.")
						.foregroundColor(.white)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Voice input & quick voice replies.")
						.foregroundColor(.white)
						.font(.interTightMedium(size: 16))
				}
				
				HStack {
					Image(.success)
					
					Text("Mix different tones in one click.")
						.foregroundColor(.white)
						.font(.interTightMedium(size: 16))
				}
			}
			
			VStack {
				if !hasUsedTrial {
					Button {
						typeSubscribe = .threeDays
						
						purchaseSelectedProduct()
					} label: {
						HStack(spacing: 15) {
							Text("Free")
								.foregroundStyle(typeSubscribe == .threeDays ? Color.black : Color.white)
								.font(.interTightSemiBold(size: typeSubscribe == .threeDays ? 18 : 16))
							if let trial = trialPackage {
								Text("/per 3 days, then \(trial.storeProduct.localizedPriceString)/weekly")
									.foregroundStyle(Color.lightGray)
									.font(.interTightRegular(size: 16))
							}
							
							Spacer()
							
							Image(typeSubscribe == .threeDays ? .selectorOn : .selectorOff)
						}
						.padding()
						.frame(width: SizeScreen().width - 54)
						.background(typeSubscribe == .threeDays ? .white : Color.init(hex: "#252525"))
						.cornerRadius(16)
					}
				}
				
				Button {
					typeSubscribe = .week
					
					purchaseSelectedProduct()
				} label: {
					HStack(spacing: 15) {
						if let weekly = weeklyPackage {
							Text(weekly.storeProduct.localizedPriceString)
								.foregroundStyle(typeSubscribe == .week ? Color.black : Color.white)
								.font(.interTightSemiBold(size: typeSubscribe == .week ? 18 : 16))
						}
						
						Text("/per week")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .week ? .selectorOn : .selectorOff)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .week ? .white : Color.init(hex: "#252525"))
					.cornerRadius(16)
				}
				
				Button {
					typeSubscribe = .month
					
					purchaseSelectedProduct()
				} label: {
					HStack(spacing: 15) {
						if let monthly = monthlyPackage {
							Text(monthly.storeProduct.localizedPriceString)
								.foregroundStyle(typeSubscribe == .month ? Color.black : Color.white)
								.font(.interTightSemiBold(size: typeSubscribe == .month ? 18 : 16))
						}
						
						Text("/per month")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .month ? .selectorOn : .selectorOff)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .month ? .white : Color.init(hex: "#252525"))
					.cornerRadius(16)
				}
				
				Button {
					typeSubscribe = .oneGeneration
					
					purchaseSelectedProduct()
				} label: {
					HStack(spacing: 15) {
						if let oneGeneration = lifetimePackage {
							Text(oneGeneration.storeProduct.localizedPriceString)
								.foregroundStyle(typeSubscribe == .oneGeneration ? Color.black : Color.white)
								.font(.interTightSemiBold(size: typeSubscribe == .oneGeneration ? 18 : 16))
						}
						
						Text("/per one generation")
							.foregroundStyle(Color.lightGray)
							.font(.interTightRegular(size: 16))
						
						Spacer()
						
						Image(typeSubscribe == .oneGeneration ? .selectorOn : .selectorOff)
					}
					.padding()
					.frame(width: SizeScreen().width - 54)
					.background(typeSubscribe == .oneGeneration ? .white : Color.init(hex: "#252525"))
					.cornerRadius(16)
				}
			}
			.padding()
			.frame(width: SizeScreen().width - 32)
			.background(Color.init(hex: "#141414"))
			.cornerRadius(24)

			if !isSmalliPhone() {
				Spacer()
			}
			
			if !hasUsedTrial {
				Button {
					typeSubscribe = .threeDays
					
					purchaseSelectedProduct()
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
			}
			
			HStack {
				Button {
					if let url = URL(string: " https://sites.google.com/view/flairai-app/terms-of-use") {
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
			
			//Spacer()
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(
			Image(.darkBkg)
				.resizable()
				.ignoresSafeArea()
		)
		.onAppear {
			loadOfferings()
			
			DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
				withAnimation {
					showCloseButton = true
				}
			}
		}
	}
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
	
	func purchaseSelectedProduct() {
		Task {
			do {
				let offerings = try await Purchases.shared.offerings()
				guard let offering = offerings.current else {
					print("⚠️ No current offering found")
					return
				}

				var package: Package?

				switch typeSubscribe {
				case .threeDays:
					package = offering.availablePackages.first { $0.storeProduct.productIdentifier == "trial" }
				case .week:
					package = offering.availablePackages.first { $0.storeProduct.productIdentifier == "flair_week_premium" }
				case .month:
					package = offering.availablePackages.first { $0.storeProduct.productIdentifier == "flair_month_premium" }
				case .oneGeneration:
					package = offering.availablePackages.first { $0.storeProduct.productIdentifier == "com.flairai.single_generation" }
				default:
					break
				}

				guard let selectedPackage = package else {
					print("⚠️ Package not found for selected type")
					offering.availablePackages.forEach {
						print("🧾 \($0.storeProduct.productIdentifier)")
					}
					return
				}

				let result = try await Purchases.shared.purchase(package: selectedPackage)

				// Проверка на подписку
				if result.customerInfo.entitlements["Pro"]?.isActive == true {
					flairAIViewModel.showPaywall = false
				}

				// Проверка на разовую покупку
				if result.transaction?.productIdentifier == "com.flairai.single_generation" {
					subscriptionManager.setSingleGenerationPurchased()
					flairAIViewModel.showPaywall = false
					print("✅ Куплена одна генерация")
				}
				
				if selectedPackage.storeProduct.productIdentifier == "weekly_with_trial" {
					hasUsedTrial = true
				}

			} catch {
				print("❌ Purchase failed: \(error.localizedDescription)")
			}
		}
	}

	
	private func loadOfferings() {
		Purchases.shared.getOfferings { offerings, error in
			DispatchQueue.main.async {
				if error != nil {
					
				} else if let offering = offerings?.current {
					weeklyPackage = offering.package(identifier: "$rc_weekly")
					monthlyPackage = offering.package(identifier: "$rc_monthly")
					lifetimePackage = offering.package(identifier: "$rc_lifetime")
					trialPackage = offering.package(identifier: "$rc_annual")
				} else {
					self.error = "Не найден текущий offering"
				}
			}
		}
	}
}

#Preview {
	DarkPaywallView()
}
