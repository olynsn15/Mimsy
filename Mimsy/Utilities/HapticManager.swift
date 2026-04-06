//
//  HapticManager.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import UIKit

class HapticManager {
    static let shared = HapticManager()
    
    func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
    
    func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
    
    func celebrationPattern() {
        DispatchQueue.main.async {
            self.impact(.light)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { self.impact(.medium) }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { self.impact(.heavy) }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { self.notification(.success) }
        }
    }
}
