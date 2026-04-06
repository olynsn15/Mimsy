//
//  SimilarityResult.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation

enum SimilarityExpression {
    case soulmate
    case bestie
    case siblings
    case plotTwist
}

struct SimilarityResult {
    let matchCount: Int
    let title: String
    let subtitle: String
    let expression: SimilarityExpression
}
