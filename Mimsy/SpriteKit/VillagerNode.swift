//
//  VillagerNode.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SpriteKit

class VillagerNode: SKNode {
    private var bodyNode: SKSpriteNode?
    private var headNode: SKSpriteNode?
    private var outfitNode: SKSpriteNode?
    private var handheldNode: SKSpriteNode?
    private var headAccessoryNode: SKSpriteNode?
    
    func build(from villager: Villager) {
        removeAllChildren()
        
        // BODY
        let body = SKSpriteNode(imageNamed: "body_\(villager.species.rawValue)")
        body.anchorPoint = CGPoint(x: 0.5, y: 0)
        body.setScale(0.55)
        body.position = .zero
        body.zPosition = 0
        addChild(body)
        bodyNode = body
        let scaledBodyHeight = body.size.height * 0.55
        
        // HEAD
        let head = SKSpriteNode(imageNamed: "head_\(villager.species.rawValue)")
        head.anchorPoint = CGPoint(x: 0.5, y: 0)
        head.setScale(0.6)
        head.position = CGPoint(
            x: 0,
            y: scaledBodyHeight * 1.65
        )
        head.zPosition = 1
        addChild(head)
        headNode = head
        
        // OUTFIT
        let outfit = SKSpriteNode(imageNamed: "outfit_\(villager.outfitPattern.rawValue)")
        outfit.anchorPoint = CGPoint(x: 0.5, y: 0)
        outfit.setScale(0.55)
        outfit.position = CGPoint(
            x: 0,
            y: scaledBodyHeight * 1
        )
        outfit.zPosition = 2
        addChild(outfit)
        outfitNode = outfit
        
        // HANDHELD
        let handheld = SKSpriteNode(imageNamed: "hand_\(villager.handheldItem.rawValue)")
        handheld.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        handheld.setScale(0.55)
        handheld.position = CGPoint(
            x: -scaledBodyHeight * 0.9,
            y: scaledBodyHeight * 1.3
        )
        handheld.zPosition = 3
        addChild(handheld)
        handheldNode = handheld
        
        // HEAD
        let headAcc = SKSpriteNode(imageNamed: "headacc_\(villager.headAccessory.rawValue)")
        headAcc.anchorPoint = CGPoint(x: 0.5, y: 0.5)
        headAcc.setScale(0.65)
        headAcc.position = CGPoint(
            x: 0,
            y: scaledBodyHeight * 3
        )
        headAcc.zPosition = 4
        addChild(headAcc)
        headAccessoryNode = headAcc
    }
}
