//
//  VillagerScene.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SpriteKit

class VillagerScene: SKScene {
    
    var villagerNode: VillagerNode?
    var nearbyNode: VillagerNode?
    
    var villager: Villager?
    
    var nodeScale: CGFloat = 1.0
    
    override func didMove(to view: SKView) {
        backgroundColor = .clear
        scaleMode = .resizeFill
        setupVillager()
    }
    
    // MARK: - Setup Main Villager
    
    func setupVillager() {
        guard let villager = villager else { return }
        
        removeAllChildren()
        
        let mainNode = VillagerNode()
        mainNode.build(from: villager)
        
        mainNode.setScale(nodeScale)
        mainNode.position = CGPoint(
            x: size.width * 0.5,
            y: size.height * 0.25
        )
        mainNode.zPosition = 10
        
        addChild(mainNode)
        villagerNode = mainNode
        
        VillagerAnimator.idleSway(on: mainNode)
    }
    
    // MARK: - Update Nearby Villager
    
    func updateNearbyVillager(_ nearby: Villager?) {
        
        // remove existing nearby node
        nearbyNode?.removeFromParent()
        nearbyNode = nil
        
        guard let nearby = nearby else { return }
        
        let node = VillagerNode()
        node.build(from: nearby)
        
        node.setScale(nodeScale * 0.5)
        
        node.position = CGPoint(
            x: size.width * 0.85,
            y: size.height * 0.3
        )
        
        node.zPosition = 0
        node.alpha = 0.9
        
        // floating animation
        let float = SKAction.sequence([
            .moveBy(x: 0, y: 5, duration: 1),
            .moveBy(x: 0, y: -5, duration: 1)
        ])
        
        node.run(.repeatForever(float))
        
        addChild(node)
        nearbyNode = node
    }
    
    // MARK: - Mood Animation
    
    func playMood(_ mood: VillagerMood) {
        guard let node = villagerNode else { return }
        
        switch mood {
        case .idle:
            VillagerAnimator.idleSway(on: node)
        case .happy:
            VillagerAnimator.happy(on: node)
        case .angry:
            VillagerAnimator.angry(on: node)
        case .dizzy:
            VillagerAnimator.dizzy(on: node)
        }
    }
}
