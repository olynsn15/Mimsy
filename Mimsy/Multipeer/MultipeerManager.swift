//
//  MultipeerManager.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import Foundation
import MultipeerConnectivity
import Combine

enum PeerMessage: Codable {
    case villager(Villager)
    case connectionRequest
    case connectionAccepted
    
    enum CodingKeys: String, CodingKey {
        case type
        case villager
    }
    
    enum MessageType: String, Codable {
        case villager
        case connectionRequest
        case connectionAccepted
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        switch self {
        case .villager(let villager):
            try container.encode(MessageType.villager, forKey: .type)
            try container.encode(villager, forKey: .villager)
            
        case .connectionRequest:
            try container.encode(MessageType.connectionRequest, forKey: .type)
            
        case .connectionAccepted:
            try container.encode(MessageType.connectionAccepted, forKey: .type)
        }
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let type = try container.decode(MessageType.self, forKey: .type)
        
        switch type {
        case .villager:
            let villager = try container.decode(Villager.self, forKey: .villager)
            self = .villager(villager)
            
        case .connectionRequest:
            self = .connectionRequest
            
        case .connectionAccepted:
            self = .connectionAccepted
        }
    }
}

class MultipeerManager: NSObject, ObservableObject {
    
    @Published var nearbyVillager: Villager? = nil
    @Published var isConnected: Bool = false
    
    @Published var incomingRequest = false
    @Published var hasAgreed = false
    @Published var otherHasAgreed = false
    @Published var hasSentRequest = false
    
    private let serviceType = "mimsy-app"
    
    private var myPeerID: MCPeerID
    private var session: MCSession
    private var advertiser: MCNearbyServiceAdvertiser
    private var browser: MCNearbyServiceBrowser
    
    private var sendTimer: Timer?
    
    var myVillager: Villager?
    
    init(villager: Villager) {
        self.myVillager = villager
        self.myPeerID = MCPeerID(displayName: villager.name)
        self.session = MCSession(peer: myPeerID, securityIdentity: nil, encryptionPreference: .required)
        self.advertiser = MCNearbyServiceAdvertiser(peer: myPeerID, discoveryInfo: nil, serviceType: serviceType)
        self.browser = MCNearbyServiceBrowser(peer: myPeerID, serviceType: serviceType)
        
        super.init()
        
        session.delegate = self
        advertiser.delegate = self
        browser.delegate = self
    }
    
    // MARK: - Public Actions
    
    func start() {
        advertiser.startAdvertisingPeer()
        browser.startBrowsingForPeers()
        
        // kirim data hanya kalau ada peer
        sendTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if !self.session.connectedPeers.isEmpty {
                self.sendMyVillager()
            }
        }
    }
    
    func stop() {
        advertiser.stopAdvertisingPeer()
        browser.stopBrowsingForPeers()
        session.disconnect()
        
        sendTimer?.invalidate()
        sendTimer = nil
        
        nearbyVillager = nil
        resetConnectionState()
    }
    
    func send(_ message: PeerMessage) {
        guard !session.connectedPeers.isEmpty,
              let data = try? JSONEncoder().encode(message)
        else { return }
        
        try? session.send(data, toPeers: session.connectedPeers, with: .reliable)
    }
    
    func sendMyVillager() {
        guard let villager = myVillager else { return }
        send(.villager(villager))
    }
    
    func sendRequest() {
        guard !hasSentRequest else { return }
        
        hasSentRequest = true
        incomingRequest = true
        
        send(.connectionRequest)
    }
    
    func acceptConnection() {
        guard !hasAgreed else { return }
        
        hasAgreed = true
        send(.connectionAccepted)
    }
    
    func resetConnectionState() {
        incomingRequest = false
        hasAgreed = false
        otherHasAgreed = false
        hasSentRequest = false
    }
}

// MARK: - MCSessionDelegate

extension MultipeerManager: MCSessionDelegate {
    
    func session(_ session: MCSession, peer peerID: MCPeerID, didChange state: MCSessionState) {
        DispatchQueue.main.async {
            self.isConnected = state == .connected
            
            if state == .connected {
                self.sendMyVillager()
            }
            
            if state == .notConnected {
                self.nearbyVillager = nil
                self.resetConnectionState()
            }
        }
    }
    
    func session(_ session: MCSession, didReceive data: Data, fromPeer peerID: MCPeerID) {
        
        // ❗ FIX: ignore diri sendiri
        if peerID == myPeerID { return }
        
        if let message = try? JSONDecoder().decode(PeerMessage.self, from: data) {
            DispatchQueue.main.async {
                switch message {
                    
                case .villager(let villager):
                    if villager.peerID == self.myVillager?.peerID {
                            return
                        }
                    
                    self.nearbyVillager = villager
                    
                case .connectionRequest:
                    if !self.incomingRequest {
                        self.incomingRequest = true
                    }
                    
                case .connectionAccepted:
                    self.otherHasAgreed = true
                }
            }
        }
    }
    
    func session(_ session: MCSession, didReceive stream: InputStream, withName streamName: String, fromPeer peerID: MCPeerID) {}
    
    func session(_ session: MCSession, didStartReceivingResourceWithName resourceName: String, fromPeer peerID: MCPeerID, with progress: Progress) {}
    
    func session(_ session: MCSession, didFinishReceivingResourceWithName resourceName: String, fromPeer peerID: MCPeerID, at localURL: URL?, withError error: Error?) {}
}

// MARK: - Advertiser

extension MultipeerManager: MCNearbyServiceAdvertiserDelegate {
    
    func advertiser(_ advertiser: MCNearbyServiceAdvertiser,
                    didReceiveInvitationFromPeer peerID: MCPeerID,
                    withContext context: Data?,
                    invitationHandler: @escaping (Bool, MCSession?) -> Void) {
        
        invitationHandler(true, session)
    }
}

// MARK: - Browser

extension MultipeerManager: MCNearbyServiceBrowserDelegate {
    
    func browser(_ browser: MCNearbyServiceBrowser,
                 foundPeer peerID: MCPeerID,
                 withDiscoveryInfo info: [String: String]?) {
        
        // ❗ FIX: jangan connect ke diri sendiri
        if peerID == myPeerID { return }
        
        browser.invitePeer(peerID, to: session, withContext: nil, timeout: 10)
    }
    
    func browser(_ browser: MCNearbyServiceBrowser, lostPeer peerID: MCPeerID) {
        DispatchQueue.main.async {
            self.nearbyVillager = nil
            self.resetConnectionState()
        }
    }
}
