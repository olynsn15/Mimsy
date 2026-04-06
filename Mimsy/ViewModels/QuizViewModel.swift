//
//  QuizViewModel.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation
import Combine

// ObservableObject = a data model that SwiftUI can “watch”
class QuizViewModel: ObservableObject {
    // @Published is a special marker that tells SwiftUI: “If this value changes, notify everyone watching.”
    @Published var currentQuestionIndex: Int = 0
    @Published var selectedChoiceIndex: Int? = nil
    @Published var isQuizComplete: Bool = false
    
    // answers
    var selectedSpecies: Species?
    var selectedOutfit: OutfitPattern?
    var selectedHandheld: HandheldItem?
    var selectedHeadAccessory: HeadAccessory?
    
    @Published var userName: String = ""
    
    let questions = QuizQuestion.allQuestion
    
    @Published private(set) var isProcessing = false
    
    var currentQuestion: QuizQuestion {
        questions[currentQuestionIndex]
    }
    
    var isLastQuestion: Bool {
        currentQuestionIndex == questions.count - 1
    }
    
    func selectChoice(at index: Int) {
        selectedChoiceIndex = index
    }
    
    func confirmSelection() {
        guard let index = selectedChoiceIndex else { return }
        
        print("=== confirmSelection ===")
        print("currentQuestionIndex: \(currentQuestionIndex)")
        print("selectedChoiceIndex: \(index)")
        print("choices count: \(currentQuestion.choices.count)")
        print("trait picked: \(currentQuestion.choices[index].trait)")
        
        let trait = currentQuestion.choices[index].trait
        
        switch trait {
        case .species(let s): selectedSpecies = s
        case .outfit(let o): selectedOutfit = o
        case .handheld(let h): selectedHandheld = h
        case .headAccessory(let a): selectedHeadAccessory = a
        }
        
        if isLastQuestion {
            isQuizComplete = true
        } else {
            currentQuestionIndex += 1
            selectedChoiceIndex = nil
        }
        
        isProcessing = false
    }
    
    func buildVillager() -> Villager? {
        // guard makes sure every variable needed is completed before a villager is made
        guard
            let species = selectedSpecies,
            let outfit = selectedOutfit,
            let handheld = selectedHandheld,
            let headAcc = selectedHeadAccessory
        else { return nil }
        
        print("=== buildVillager ===")
        print("species: \(species)")
        print("outfit: \(outfit)")
        print("handheld: \(handheld)")
        print("headAcc: \(headAcc)")
        
        return Villager(name: userName, species: species, outfitPattern: outfit, handheldItem: handheld, headAccessory: headAcc)
    }
}
