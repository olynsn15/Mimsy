//
//  AudioManager.swift
//  Mimsy
//
//  Created by Carolyn Santana on 26/03/26.
//

import AVFoundation

class AudioManager {
    static let shared = AudioManager()
    
    private var bgmPlayer: AVAudioPlayer?
    private var sfxPlayer: AVAudioPlayer?
    
    // MAIN BGM
    func playBackgroundMusic() {
        guard let url = Bundle.main.url(forResource: "bgm", withExtension: "mp3") else {
            print("bgm file not found")
            return
        }
        
        do {
            bgmPlayer = try AVAudioPlayer(contentsOf: url)
            bgmPlayer?.numberOfLoops = -1
            bgmPlayer?.volume = 0
            bgmPlayer?.play()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.bgmPlayer?.setVolume(0.5, fadeDuration: 2)
            }
        } catch {
            print("error playing BGM:", error)
        }
    }
    
    func stopBGM() {
        bgmPlayer?.stop()
    }
    
    // SFX
    func playSFX(named sound: String) {
        guard let url = Bundle.main.url(forResource: sound, withExtension: nil) else {
            print("SFX not found:", sound)
            return
        }
        
        do {
            sfxPlayer = try AVAudioPlayer(contentsOf: url)
            sfxPlayer?.volume = 1.0
            sfxPlayer?.play()
        } catch {
            print("error playing SFX:", error)
        }
    }
}
