//
//  VillagerAnimator.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SpriteKit

class VillagerAnimator {
    
    static func idleSway(on node: SKNode) {
        node.removeAllActions()
        
        let swayRight = SKAction.rotate(byAngle: 0.05, duration: 1.0)
        let swayLeft = SKAction.rotate(byAngle: -0.05, duration: 1.0)
        
        let sway = SKAction.sequence([swayRight, swayLeft])
        node.run(SKAction.repeatForever(sway), withKey: "idle")
    }
    
    static func happy(on node: SKNode) {
        node.removeAllActions()
        
        let bounce = SKAction.sequence([
            SKAction.moveBy(x: 0, y: 10, duration: 0.15),
            SKAction.moveBy(x: 0, y: -10, duration: 0.15)
        ])
        
        node.run(SKAction.sequence([
            SKAction.repeat(bounce, count: 2),
            SKAction.run { idleSway(on: node) }
        ]))
    }
    
    static func angry(on node: SKNode) {
        node.removeAllActions()
        
        let shake = SKAction.sequence([
            SKAction.moveBy(x: -8, y: 0, duration: 0.05),
            SKAction.moveBy(x: 8, y: 0, duration: 0.05)
        ])
        
        node.run(SKAction.sequence([
            SKAction.repeat(shake, count: 4),
            SKAction.run { idleSway(on: node) }
        ]))
    }
    
    static func dizzy(on node: SKNode) {
        node.removeAllActions()
        
        let spin = SKAction.rotate(byAngle: .pi * 2, duration: 0.5)
        
        node.run(SKAction.sequence([
            SKAction.repeat(spin, count: 2),
            SKAction.rotate(toAngle: 0, duration: 0.2),
            SKAction.run { idleSway(on: node) }
        ]))
    }
    
    static func jump(on node: SKNode) {
        node.removeAllActions()
        
        let jumpUp = SKAction.moveBy(x: 0, y: 30, duration: 0.2)
        jumpUp.timingMode = .easeOut
        
        let fallDown = SKAction.moveBy(x: 0, y: -30, duration: 0.25)
        fallDown.timingMode = .easeIn
        
        let jump = SKAction.sequence([jumpUp, fallDown])
        
        node.run(SKAction.sequence([
            SKAction.repeat(jump, count: 2),
            SKAction.run { idleSway(on: node) }
        ]))
    }
}
