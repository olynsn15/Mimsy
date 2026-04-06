//
//  SimilarityViewModel.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation
import Combine

class SimilarityViewModel: ObservableObject {
    @Published var result: SimilarityResult? = nil
    @Published var isRevealed: Bool = false
    
    func calculate(villager1: Villager, villager2: Villager) {
        var matchCount = 0
        
        if villager1.species == villager2.species {
            matchCount += 1
        }
        if villager1.outfitPattern == villager2.outfitPattern {
            matchCount += 1
        }
        if villager1.handheldItem == villager2.handheldItem {
            matchCount += 1
        }
        if villager1.headAccessory == villager2.headAccessory {
            matchCount += 1
        }
        
        let expression: SimilarityExpression
        let title: String
        let subtitle: String
        
        switch matchCount {
        case 4:
            expression = .soulmate
            title = "Soulmate Villagers 🌟"
            subtitle = "Somehow ended up in the same village for a reason."
        case 3:
            expression = .bestie
            title = "Two Peas in a Village 🌿"
            subtitle = "Different enough to be interesting, same enough to just get it."
        case 2:
            expression = .siblings
            title = "Village Neighbors 🏡"
            subtitle = "You'd definitely stop to chat by the bulletin board."
        default:
            expression = .plotTwist
            title = "Unexpected Villagers 🍃"
            subtitle = "The universe planted you in the same village for a reason — figure it out."
        }
        
        result = SimilarityResult(
            matchCount: matchCount,
            title: title,
            subtitle: subtitle,
            expression: expression
        )
    }
    
    func reveal() {
        isRevealed = true
    }
}
