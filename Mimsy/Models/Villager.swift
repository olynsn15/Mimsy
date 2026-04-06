//
//  Villager.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation

enum Species: String, Codable, CaseIterable {
    case cat, bunny, bear, deer
    
    var displayName: String {
        switch self {
        case .cat: return "Cat"
        case .bunny: return "Bunny"
        case .bear: return "Bear"
        case .deer: return "Deer"
        }
    }
}

enum OutfitPattern: String, Codable, CaseIterable {
    case floral, stripes, polkadot, checkered
}

enum HandheldItem: String, Codable, CaseIterable {
    case envelope, flower, drink, controller
}

enum HeadAccessory: String, Codable, CaseIterable {
    case bow, tophat, sprout, starpin
}

struct Villager: Codable, Equatable, Identifiable, Hashable {
    var id: String { peerID }
    var name: String
    var species: Species
    var outfitPattern: OutfitPattern
    var handheldItem: HandheldItem
    var headAccessory: HeadAccessory
    var peerID: String = UUID().uuidString
}
