//
//  QuizQuestion.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import Foundation

enum TraitAnswer {
    case species(Species)
    case outfit(OutfitPattern)
    case handheld(HandheldItem)
    case headAccessory(HeadAccessory)
}

struct QuizChoice {
    let text: String
    let trait: TraitAnswer
}

struct QuizQuestion {
    let questionText: String
    let choices: [QuizChoice]
}

extension QuizQuestion {
    static let allQuestion: [QuizQuestion] = [
        QuizQuestion(
            questionText: "You step outside and see a neighbor watering their flowers. They look up and smile. You...",
            choices: [
                QuizChoice(text: "Smile back and keep walking.", trait: .species(.cat)),
                QuizChoice(text: "Drop everything and run over — new friend unlocked!", trait: .species(.bunny)),
                QuizChoice(text: "A wave from a safe distance feels just right for now.", trait: .species(.bear)),
                QuizChoice(text: "Suddenly find a nearby tree very interesting.", trait: .species(.deer))
            ]
        ),
        QuizQuestion(
            questionText: "The village bulletin board says there's a bonfire at the plaza tonight. You have the whole afternoon...",
            choices: [
                QuizChoice(text: "Spend the afternoon making a very detailed plan that you'll mostly ignore.", trait: .outfit(.floral)),
                QuizChoice(text: "Head over early to help set up before anyone arrives.", trait: .outfit(.stripes)),
                QuizChoice(text: "Take a nap under a tree and figure out the rest later.", trait: .outfit(.polkadot)),
                QuizChoice(text: "Wander around the village and maybe show up eventually.", trait: .outfit(.checkered))
            ]
        ),
        QuizQuestion(
            questionText: "At the bonfire, someone's sitting alone at the edge. You...",
            choices: [
                QuizChoice(text: "Make a mental note to write them a nice letter later tonight.", trait: .handheld(.envelope)),
                QuizChoice(text: "Walk over quietly and offer them some of your food.", trait: .handheld(.flower)),
                QuizChoice(text: "Quietly settle beside them and let the fire do the talking first.", trait: .handheld(.drink)),
                QuizChoice(text: "Scoot over and ask if they want to catch fireflies after this.", trait: .handheld(.controller))
            ]
        ),
        QuizQuestion(
            questionText: "Someone suggests making it a weekly village tradition. You...",
            choices: [
                QuizChoice(text: "You're already thinking about what to bring next week.", trait: .headAccessory(.bow)),
                QuizChoice(text: "Say \"sounds lovely!\" while quietly hoping someone else organizes it.", trait: .headAccessory(.tophat)),
                QuizChoice(text: "Sit back and soak it in — this is exactly the kind of thing you moved here for.", trait: .headAccessory(.sprout)),
                QuizChoice(text: "Volunteer to make a sign for the bulletin board and actually follow through.", trait: .headAccessory(.starpin))
            ]
        )
    ]
}
