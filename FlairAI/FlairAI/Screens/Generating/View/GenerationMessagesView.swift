//
//  GenerationMessagesView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import SwiftUI

struct GenerationMessagesView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	@ObservedObject var viewModel: GeneratingViewModel
	@EnvironmentObject var subscriptionManager: SubscriptionManager
	@StateObject var generationManager = GenerationLimitManager()
	
	let bottomID = "BOTTOM"
	
	var body: some View {
		ZStack {
			VStack(spacing: 20) {
				HStack {
					Button {
						flairAIViewModel.showMenu.toggle()
					} label: {
						Image(.menu)
					}
					
					Spacer()
					
					HStack {
						Image(.subtract)
							.resizable()
							.frame(width: 36.8, height: 25.8)
						
						Text("flair AI")
							.font(.interTightSemiBold(size: 24))
					}
					.padding(.trailing)
					
					Spacer()
					
					Button {
						flairAIViewModel.showPaywall.toggle()
					} label: {
						Image(.premium)
					}
				}
				.padding(.horizontal)
				
				ScrollViewReader { scrollProxy in
					ScrollView {
						VStack(alignment: .leading, spacing: 20) {
							VStack(alignment: .leading, spacing: 10) {
								ForEach(viewModel.generationMessahes, id: \.self) { text in
									MessageCardView(messageText: text)
								}
							}
							
							HStack {
								Image(.waitGeneration)
								
								Spacer()
							}
							.padding(.horizontal)
							
							Color.clear
								.frame(height: 1)
								.id(bottomID)
						}
					}
					.onAppear {
							DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
								withAnimation {
									scrollProxy.scrollTo(bottomID, anchor: .bottom)
								}
							}
						}
					.onChange(of: viewModel.generationMessahes) { _ in
							DispatchQueue.main.async {
								withAnimation {
									scrollProxy.scrollTo(bottomID, anchor: .bottom)
								}
							}
						}
				}
				
				generationBtn()
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.background(
				Image(.onboardingBkg)
					.resizable()
					.ignoresSafeArea()
			)
			.ignoresSafeArea(.container, edges: .bottom)
		}
		.alert("Error", isPresented: Binding(get: {
					viewModel.errorMessage != nil
				}, set: { _ in
					viewModel.errorMessage = nil
				}), actions: {
					Button("OK", role: .cancel) { viewModel.errorMessage = nil }
				}, message: {
					Text(viewModel.errorMessage ?? "Unknown error")
				})
	}
	
	func isSmalliPhone() -> Bool {
		let size = UIScreen.main.bounds.size
		return (size.height == 667 || size.width == 667)
	}
	
	func generationBtn() -> some View {
		VStack(spacing: 20) {
			if subscriptionManager.hasSingleGeneration {
				if !viewModel.generation {
					Button {
						flairAIViewModel.showPaywall.toggle()
					} label: {
						HStack {
							Image("crown")
							
							Text("Upgrade to Premium")
								.font(.system(size: 20, weight: .semibold))
								.foregroundColor(.white)
						}
						.frame(maxWidth: .infinity, minHeight: 60)
						.background(
							LinearGradient(
								gradient: Gradient(colors: [Color(white: 0.15), Color.black]),
								startPoint: .top,
								endPoint: .bottom
							)
						)
						.clipShape(Capsule())
						.overlay(
							Capsule()
								.stroke(Color.black.opacity(0.6), lineWidth: 1.5)
						)
						.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
						.padding(.horizontal)
					}
				} else {
					HStack {
						LoadingDotsView()
						
						Text("Generating")
							.font(.system(size: 20, weight: .semibold))
							.foregroundColor(.white)
					}
					.frame(maxWidth: .infinity, minHeight: 60)
					.background(Color(hex: "#949494"))
					.clipShape(Capsule())
					.overlay(
						Capsule()
							.stroke(Color(hex: "#949494").opacity(0.6), lineWidth: 1.5)
					)
					.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
					.padding(.horizontal)
				}
			} else {
				if subscriptionManager.isSubscribed || generationManager.hasFreeGenerations {
					if !viewModel.generation {
						RoundedBlackButton(title: "Generate more") {
							if !subscriptionManager.isSubscribed {
								generationManager.useFreeGeneration()
							}
							viewModel.generate()
						}
					} else {
						HStack {
							LoadingDotsView()
							
							Text("Generating")
								.font(.system(size: 20, weight: .semibold))
								.foregroundColor(.white)
						}
						.frame(maxWidth: .infinity, minHeight: 60)
						.background(Color(hex: "#949494"))
						.clipShape(Capsule())
						.overlay(
							Capsule()
								.stroke(Color(hex: "#949494").opacity(0.6), lineWidth: 1.5)
						)
						.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
						.padding(.horizontal)
					}

					if !subscriptionManager.isSubscribed {
						(
							Text("\(generationManager.remainingFreeGenerations) free generate")
								.foregroundColor(.black)
								.font(.interTightSemiBold(size: 20))
							+
							Text(" left")
								.foregroundColor(.black)
								.font(.interTightRegular(size: 20))
						)
					}
				} else {
					// Нет подписки и бесплатные генерации закончились
					Button {
						flairAIViewModel.showPaywall.toggle()
					} label: {
						HStack {
							Image("crown")
							
							Text("Upgrade to Premium")
								.font(.system(size: 20, weight: .semibold))
								.foregroundColor(.white)
						}
						.frame(maxWidth: .infinity, minHeight: 60)
						.background(
							LinearGradient(
								gradient: Gradient(colors: [Color(white: 0.15), Color.black]),
								startPoint: .top,
								endPoint: .bottom
							)
						)
						.clipShape(Capsule())
						.overlay(
							Capsule()
								.stroke(Color.black.opacity(0.6), lineWidth: 1.5)
						)
						.shadow(color: Color.black.opacity(0.3), radius: 2, x: 0, y: 2)
						.padding(.horizontal)
					}
				}
			}
		}
		.frame(width: SizeScreen().width, height: isSmalliPhone() ? SizeScreen().width / 2.5 : SizeScreen().width / 2)
		.background(
			ZStack(alignment: .top) {
				Color.white
				Rectangle()
					.fill(Color(hex: "#EAEAEA"))
					.frame(height: 1)
					.edgesIgnoringSafeArea(.horizontal)
			}
		)
		.clipShape(CustomRoundedCorners(radius: 50, corners: [.topLeft, .topRight]))
	}
}

#Preview {
	GenerationMessagesView(viewModel: GeneratingViewModel())
}

struct LoadingDotsView: View {
	@State private var scaleValues: [CGFloat] = [1, 1, 1]

	let dotCount = 3
	let dotSize: CGFloat = 8
	let dotSpacing: CGFloat = 6
	let animationDuration: Double = 0.6

	var body: some View {
		HStack(spacing: dotSpacing) {
			ForEach(0..<dotCount, id: \.self) { index in
				Circle()
					.fill(Color.white)
					.frame(width: dotSize * scaleValues[index],
						   height: dotSize * scaleValues[index])
			}
		}
		.onAppear {
			animateDots()
		}
	}

	private func animateDots() {
		for index in 0..<dotCount {
			let delay = Double(index) * (animationDuration / Double(dotCount))

			withAnimation(Animation.easeInOut(duration: animationDuration).repeatForever().delay(delay)) {
				scaleValues[index] = 1.5
			}

			// сбрасываем обратно после задержки
			DispatchQueue.main.asyncAfter(deadline: .now() + delay + animationDuration) {
				withAnimation(Animation.easeInOut(duration: animationDuration).repeatForever().delay(delay)) {
					scaleValues[index] = 1
				}
			}
		}
	}
}
