//
//  MimsyApp.swift
//  Mimsy
//
//  Created by Carolyn Santana on 24/03/26.
//

import SwiftUI

@main
struct MimsyApp: App {
    
    @Environment(\.scenePhase) var scenePhase
    
    init() {
        AudioManager.shared.playBackgroundMusic()
    }

    var body: some Scene {
        WindowGroup {
            QuizView()
        }
        .onChange(of: scenePhase) {
            switch scenePhase {
            case .active:
                AudioManager.shared.playBackgroundMusic()
            case .background:
                AudioManager.shared.stopBGM()
            default:
                break
            }
        }
    }
}
