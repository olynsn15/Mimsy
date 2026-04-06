//
//  SimilarityView.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SwiftUI
import SpriteKit

enum CookieCrackStage {
    case whole, cracked1, cracked2, broken
}

struct SimilarityView: View {
    let myVillager: Villager
    let otherVillager: Villager

    @StateObject private var viewModel = SimilarityViewModel()
    @State private var crackStage: CookieCrackStage = .whole

    // Animations
    @State private var cookieShakeOffset: CGFloat = 0
    @State private var cookieScale: CGFloat = 1.0
    @State private var cookieOpacity: Double = 1.0

    @State private var scrollOffset: CGFloat = 60
    @State private var scrollOpacity: Double = 0
    @State private var scrollScale: CGFloat = 0.85

    @State private var myScene = VillagerScene(size: CGSize(width: 200, height: 200))
    @State private var otherScene = VillagerScene(size: CGSize(width: 200, height: 200))

    @Environment(\.dismiss) var dismiss

    var isBroken: Bool { crackStage == .broken }

    var body: some View {
        ZStack {
            // Background
            Color(hex: "F5E6C8")
                .ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { handleTap() }

            // MARK: Scroll Overlay (TOP)
            if isBroken, let result = viewModel.result {
                VStack {
                    Spacer().frame(height: 120)

                    FortuneScrollView(result: result, onDismiss: { dismiss() })
                        .offset(y: scrollOffset)
                        .opacity(scrollOpacity)
                        .scaleEffect(scrollScale)

                    Spacer()
                }
                .transition(.move(edge: .top).combined(with: .opacity))
            }

            VStack(spacing: 0) {

                Spacer(minLength: 350)

                ZStack {
                    VStack(spacing: 6) {
                        SpriteView(scene: myScene, options: [.allowsTransparency])
                            .frame(width: 160, height: 300)

                        Text(myVillager.name)
                            .font(.custom("Nunito-Bold", size: 13))
                            .foregroundColor(Color(hex: "5C4033"))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 8)

                    VStack(spacing: 6) {
                        SpriteView(scene: otherScene, options: [.allowsTransparency])
                            .frame(width: 160, height: 300)

                        Text(otherVillager.name)
                            .font(.custom("Nunito-Bold", size: 13))
                            .foregroundColor(Color(hex: "5C4033"))
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.trailing, 8)

                    // COOKIE (ALL STATES VIA IMAGE)
                    FortuneCookieImage(stage: crackStage)
                        .scaleEffect(cookieScale)
                        .offset(x: cookieShakeOffset)
                        .opacity(cookieOpacity)
                }
                .frame(height: 360)

                Spacer().frame(height: 12)

                Text(hintText)
                    .font(.custom("Nunito-Bold", size: 15))
                    .foregroundColor(Color(hex: "8B6914").opacity(0.75))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)

                Spacer().frame(height: 60)
            }
        }
        .onAppear {
            myScene.scaleMode = .resizeFill
            otherScene.scaleMode = .resizeFill
            myScene.nodeScale = 0.4
            otherScene.nodeScale = 0.4
            myScene.villager = myVillager
            otherScene.villager = otherVillager
        }
        .navigationBarBackButtonHidden(true)
    }

    var hintText: String {
        switch crackStage {
        case .whole: return "Tap anywhere to crack the fortune cookie!"
        case .cracked1: return "Keep going..."
        case .cracked2: return "Almost there..."
        case .broken: return ""
        }
    }

    func handleTap() {
        guard !isBroken else { return }

        switch crackStage {
        case .whole:
            crackStage = .cracked1
            animateCrack(intensity: 1)

        case .cracked1:
            crackStage = .cracked2
            animateCrack(intensity: 2)

        case .cracked2:
            crackStage = .broken
            animateBreak()

        case .broken:
            break
        }
    }

    func animateCrack(intensity: Int) {
        withAnimation(.spring(response: 0.15, dampingFraction: 0.35)) {
            cookieScale = 1.12
        }
        withAnimation(.spring().delay(0.15)) {
            cookieScale = 1.0
        }

        let shake: CGFloat = intensity == 1 ? 5 : 9
        withAnimation(.easeInOut(duration: 0.05).repeatCount(5, autoreverses: true)) {
            cookieShakeOffset = shake
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            cookieShakeOffset = 0
        }
    }

    func animateBreak() {
        withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
            cookieScale = 1.25
        }

        withAnimation(.spring().delay(0.15)) {
            cookieScale = 1.0
        }

        viewModel.calculate(villager1: myVillager, villager2: otherVillager)
        viewModel.reveal()

        withAnimation(.spring().delay(0.4)) {
            scrollOffset = 0
            scrollOpacity = 1
            scrollScale = 1
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.65) {

            if let node1 = myScene.villagerNode {
                VillagerAnimator.jump(on: node1)
            }

            if let node2 = otherScene.villagerNode {
                VillagerAnimator.jump(on: node2)
            }

            AudioManager.shared.playSFX(named: "reveal.mp3")
        }
    }
}

struct FortuneCookieImage: View {
    let stage: CookieCrackStage

    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 120)
            .shadow(color: .black.opacity(0.2), radius: 6, y: 4)
    }

    var imageName: String {
        switch stage {
        case .whole: return "cookie_whole"
        case .cracked1: return "cookie_crack1"
        case .cracked2: return "cookie_crack2"
        case .broken: return "cookie_broken"
        }
    }
}

struct FortuneScrollView: View {
    let result: SimilarityResult
    let onDismiss: () -> Void

    var body: some View {
        VStack(spacing: 12) {

            Text("FORTUNE")
                .font(.custom("Nunito-Bold", size: 12))
                .tracking(2)
                .foregroundColor(Color(hex: "9C7B3A"))

            Text(result.title)
                .font(.custom("Nunito-Bold", size: 20))
                .multilineTextAlignment(.center)

            Text(result.subtitle)
                .font(.custom("Nunito-Regular", size: 16))
                .multilineTextAlignment(.center)
                .foregroundColor(Color(hex: "5C4020"))

            Button("Back to Home") {
                onDismiss()
            }
            .font(.custom("Nunito-Bold", size: 13))
            .padding(.all, 12)
            .background(Color(hex: "2A7C6F"))
            .cornerRadius(10)
            .foregroundColor(Color.white)

        }
        .padding(.vertical, 20)
        .padding(.horizontal, 18)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(hex: "F8F1DC"))

                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(hex: "D2B48C"), lineWidth: 1)

                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.white.opacity(0.4), lineWidth: 1)
                    .blur(radius: 1)
                    .offset(y: -1)
            }
        )
        .shadow(color: .black.opacity(0.12), radius: 8, y: 4)
        .frame(width: 320)
    }
}

#Preview {
    NavigationStack {
        SimilarityView(
            myVillager: Villager(
                name: "Mimsy",
                species: .cat,
                outfitPattern: .polkadot,
                handheldItem: .drink,
                headAccessory: .tophat
            ),
            otherVillager: Villager(
                name: "Bubbles",
                species: .cat,
                outfitPattern: .polkadot,
                handheldItem: .envelope,
                headAccessory: .bow
            )
        )
    }
}
