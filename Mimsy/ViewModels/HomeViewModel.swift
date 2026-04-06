//
//  HomeViewModel.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation
import Combine
import CoreMotion

enum VillagerMood {
    case idle, happy, angry, dizzy
}

class HomeViewModel: ObservableObject {
    @Published var mood: VillagerMood = .idle
    @Published var tapCount: Int = 0
    @Published var nearbyVillager: Villager? = nil
    
    private let motionManager = CMMotionManager()
    private var tapResetTimer: Timer?
    
    func handleTap() {
        tapCount += 1
        tapResetTimer?.invalidate()
        
        if tapCount >= 5 {
            mood = .angry
            tapCount = 0
        } else {
            mood = .happy
        }
        
        tapResetTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: false) { [weak self] _ in
            self?.mood = .idle
            self?.tapCount = 0
        }
    }
    
    func startShakeDetection() {
        guard motionManager.isAccelerometerAvailable else { return }
        motionManager.accelerometerUpdateInterval = 0.2
        
        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let data = data else { return }
            let acceleration = data.acceleration
            let magnitude = sqrt(acceleration.x * acceleration.x + acceleration.y * acceleration.y + acceleration.z * acceleration.z)
            
            if magnitude > 2.5 {
                self?.mood = .dizzy
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    self?.mood = .idle
                }
            }
        }
    }
    
    func stopShakeDetection() {
        motionManager.stopAccelerometerUpdates()
    }
}
