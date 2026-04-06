//
//  AnswerButtonView.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SwiftUI

struct AnswerButtonView: View {
    let text: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.custom("Nunito-Regular", size: 16))
                .multilineTextAlignment(.center)
                .foregroundColor(isSelected ? .black : .gray)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, 20)
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity)
                .background(isSelected ? Color.yellow : Color(UIColor.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        AnswerButtonView(
            text: "Read all, reply to none. Selectively appear.",
            isSelected: false,
            action: {}
        )
        AnswerButtonView(
            text: "Jump in immediately, send 12 voice notes.",
            isSelected: true,
            action: {}
        )
        AnswerButtonView(
            text: "Mute the notif, reply tomorrow with 'haha'",
            isSelected: false,
            action: {}
        )
        AnswerButtonView(
            text: "React with emoji to everything, say nothing.",
            isSelected: false,
            action: {}
        )
    }
    .padding()
    .background(Color(hex: "FFF8EE"))
}
