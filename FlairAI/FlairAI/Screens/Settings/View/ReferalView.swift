//
//  ReferalView.swift
//  FlairAI
//
//  Created by Кирилл Коновалов on 07.07.2025.
//

import SwiftUI

struct ReferalView: View {
	@EnvironmentObject var flairAIViewModel: FlairAIViewModel
	
	@State private var showShare = false
	
    var body: some View {
		ZStack(alignment: .topTrailing) {
			VStack(spacing: 30) {
				Image(.heartReferal)
					.padding(.top)
				
				Text("Get Premium ")
					.foregroundColor(.accent)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				+ Text("for Free")
					.foregroundColor(.black)
					.font(.interTightSemiBold(size: SizeScreen().width / 12))
				
				VStack {
					Text("Invite a friend to try Flair AI - ")
						.foregroundColor(.black)
						.font(.interTightSemiBold(size: 20))
					+ Text("they get instant AI chat help and you both enjoy 2 weeks of Premium for FREE. Unlock a full year free when 2 friends join")
						.foregroundColor(.black)
						.font(.interTightRegular(size: 20))
				}
				.padding(.horizontal)
				.multilineTextAlignment(.center)
				
				VStack {
					Text("Send your invite")
						.foregroundStyle(.lightGray)
						.font(.interTightRegular(size: 13))
					
					Button {
						UIPasteboard.general.string = "32678yahsdjkja823q9eujasdih2839d8"
					} label: {
						HStack(spacing: 16) {
							Text("32678yahsdjkja823q9eujasdih2839d8")
								.foregroundStyle(.black)
								.font(.interTightMedium(size: SizeScreen().width / 25))
							
							Image(.copyReferal)
						}
						.padding()
						.background(Color.white)
						.cornerRadius(10)
						.padding(.horizontal)
					}
				}
				
				Spacer()
				
				Button {
					showShare = true
				} label: {
					HStack {
						Image(.share)
						
						Text("Share link")
							.font(.system(size: 16, weight: .semibold))
							.foregroundColor(.white)
					}
					.frame(maxWidth: .infinity, minHeight: 48)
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
					.padding(.horizontal, 32)
				}
				.padding(.bottom)
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.background(
				Image(.onboardingBkg)
					.resizable()
					.ignoresSafeArea()
			)
			.sheet(isPresented: $showShare) {
				ShareSheet(items: ["Check this out! https://example.com"])
			}
			
			Button {
				flairAIViewModel.showReferalView.toggle()
			} label: {
				Image(.delete)
					.resizable()
					.frame(width: 50, height: 50)
			}
			.padding(.trailing)
		}
    }
}

#Preview {
    ReferalView()
}

struct ShareSheet: UIViewControllerRepresentable {
	let items: [Any]

	func makeUIViewController(context: Context) -> UIActivityViewController {
		UIActivityViewController(activityItems: items, applicationActivities: nil)
	}

	func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
