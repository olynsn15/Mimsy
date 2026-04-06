//
//  HomeView.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SwiftUI
import SpriteKit

struct HomeView: View {
    
    let villager: Villager
    
    @StateObject private var homeVM = HomeViewModel()
    @StateObject private var multipeerManager: MultipeerManager
    
    @State private var showAgreement = false
    @State private var pendingVillager: Villager?
    
    @State private var scene = VillagerScene(size: CGSize(width: 300, height: 600))
    @State private var selectedVillager: Villager?
    
    init(villager: Villager) {
        self.villager = villager
        
        _multipeerManager = StateObject(
            wrappedValue: MultipeerManager(villager: villager)
        )
    }
    
    var currentNearby: Villager? {
        multipeerManager.nearbyVillager
    }
    
    var body: some View {
        ZStack {
            
            Image("home")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                
                Text(villager.name)
                    .font(.custom("Nunito-Bold", size: 20))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.7))
                    .clipShape(Capsule())
                    .padding(.top, 150)
                
                GeometryReader { geo in
                    SpriteView(scene: scene, options: [.allowsTransparency])
                        .onAppear {
                            scene.scaleMode = .resizeFill
                            scene.villager = villager
                            scene.setupVillager()
                            
                            // ensure clean start
                            scene.updateNearbyVillager(nil)
                        }
                        .onChange(of: geo.size) { _, newSize in
                            scene.size = newSize
                        }
                }
                .onTapGesture { homeVM.handleTap() }
                
                Spacer()
            }
            
            // MARK: - Nearby Button UI
            
            if let nearby = currentNearby {
                VStack {
                    Spacer()
                    
                    HStack {
                        Spacer()
                        
                        VStack(spacing: 6) {
                            
                            Button {
                                pendingVillager = nearby
                                multipeerManager.sendRequest()
                            } label: {
                                VStack(spacing: 2) {
                                    Text("👋🍪")
                                        .font(.system(size: 20))
                                    
                                    Text("Crack Your Fortune Together")
                                        .font(.caption2.bold())
                                }
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .foregroundColor(.blue)
                            }
                            .padding(10)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 40))
                            .shadow(radius: 2)
                            .frame(maxWidth: 100)
                            
                            VStack(spacing: 4) {
                                Circle().frame(width: 8, height: 8)
                                Circle().frame(width: 5, height: 5)
                            }
                            .foregroundColor(.white)
                        }
                        .offset(x: -10, y: -450)
                    }
                }
            }
            
            // MARK: - Agreement Modal
            
            if showAgreement, let villager = pendingVillager {
                AgreementModalView(
                    villagerName: villager.name,
                    hasAgreed: multipeerManager.hasAgreed,
                    onAgree: {
                        multipeerManager.acceptConnection()
                    },
                    onCancel: {
                        showAgreement = false
                        multipeerManager.resetConnectionState()
                    }
                )
            }
        }
        
        // MARK: - Lifecycle
        
        .onAppear {
            multipeerManager.start()
            homeVM.startShakeDetection()
        }
        .onDisappear {
            multipeerManager.stop()
            homeVM.stopShakeDetection()
        }
        
        // MARK: - Mood
        
        .onChange(of: homeVM.mood) { _, mood in
            scene.playMood(mood)
        }
        
        // MARK: - Nearby Update (FIX CORE)
        
        .onChange(of: multipeerManager.nearbyVillager) { _, nearby in
            scene.updateNearbyVillager(nearby)
        }
        
        // MARK: - Agreement Flow
        
        .onChange(of: multipeerManager.incomingRequest) { _, incoming in
            if incoming {
                if let nearby = currentNearby {
                    pendingVillager = nearby
                }
                showAgreement = true
            }
        }
        
        .onChange(of: multipeerManager.hasAgreed) { _, _ in
            checkAgreement()
        }
        
        .onChange(of: multipeerManager.otherHasAgreed) { _, _ in
            checkAgreement()
        }
        
        .navigationBarBackButtonHidden(true)
        
        .navigationDestination(item: $selectedVillager) { other in
            SimilarityView(
                myVillager: villager,
                otherVillager: other
            )
        }
    }
}

// MARK: - Agreement Logic

extension HomeView {
    
    func checkAgreement() {
        if multipeerManager.hasAgreed && multipeerManager.otherHasAgreed {
            
            if let villager = pendingVillager {
                selectedVillager = villager
            }
            
            showAgreement = false
            multipeerManager.resetConnectionState()
        }
    }
}
