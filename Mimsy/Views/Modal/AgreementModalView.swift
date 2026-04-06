//
//  AgreementModalView.swift
//  Mimsy
//
//  Created by Carolyn Santana on 29/03/26.
//


import SwiftUI

struct AgreementModalView: View {
    let villagerName: String
    let hasAgreed: Bool
    
    let onAgree: () -> Void
    let onCancel: () -> Void
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                
                Text("🫂")
                    .font(.system(size: 40))
                
                Text("Connect with \(villagerName)?")
                    .font(.custom("Nunito-Bold", size: 20))
                    .multilineTextAlignment(.center)
                
                if hasAgreed {
                    Text("Waiting for them to agree...")
                        .font(.custom("Nunito-Regular", size: 14))
                        .foregroundColor(.gray)
                } else {
                    Text("You'll reveal your vibe match together ✨")
                        .font(.custom("Nunito-Regular", size: 14))
                        .foregroundColor(.gray)
                }
                
                HStack(spacing: 12) {
                    
                    if !hasAgreed {
                        Button(action: onCancel) {
                            Text("Not now")
                                .font(.custom("Nunito-Regular", size: 16))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    
                    Button(action: onAgree) {
                        Text(hasAgreed ? "Agreed ✅" : "Agree 🤝")
                            .font(.custom("Nunito-Regular", size: 16))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(hasAgreed ? Color.gray : Color(hex: "2A7C6F"))
                            .foregroundColor(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(hasAgreed)
                }
            }
            .padding(24)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(40)
            .shadow(color: .black.opacity(0.2), radius: 6, y: 4)
        }
    }
}

#Preview {
    AgreementModalView(
        villagerName: "Milly",
        hasAgreed: false,
        onAgree: {},
        onCancel: {}
    )
}
