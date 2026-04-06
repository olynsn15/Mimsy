//
//  QuizView.swift
//  Mimsy
//
//  Created by Carolyn Santana on 25/03/26.
//

import SwiftUI

struct QuizView: View {
    
    @StateObject private var viewModel = QuizViewModel()
    @State private var createdVillager: Villager?
    
    @State private var step: Int = 0 // 0 = welcome
    
    @FocusState private var isTextFieldFocused: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(hex: "FFF8EE")
                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    
                    Spacer(minLength: 20)
                    
                    if step == 0 {
                        VStack(spacing: 16) {
                            
                            Text("🌿")
                                .font(.system(size: 50))
                            
                            Text("Welcome to Mimsy!")
                                .font(.custom("Nunito-Bold", size: 30))
                            
                            Text("Let's create your very own villager and see who shares your vibe ✨")
                                .font(.custom("Nunito-Regular", size: 25))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 50)
                        }
                    }
                    
                    else if step == 1 {
                        VStack(spacing: 16) {
                            
                            Text("Name your villager")
                                .font(.custom("Nunito-Bold", size: 25))
                            
                            TextField("Enter name...", text: $viewModel.userName)
                                .font(.custom("Nunito-Regular", size: 16))
                                .padding()
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .padding(.horizontal, 40)
                                .focused($isTextFieldFocused)
                                .submitLabel(.done)
                        }
                    }
                    
                    else if step == 2 {
                        VStack(spacing: 16) {
                            
                            Text("🌱")
                                .font(.system(size: 50))
                            
                            Text("A New Beginning")
                                .font(.custom("Nunito-Bold", size: 30))
                            
                            Text("You have just moved to a small calm village. On your first day, you go out to explore ☀️")
                                .font(.custom("Nunito-Regular", size: 25))
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                        }
                    }
                    
                    else if step > 2 && !viewModel.isQuizComplete {
                        
                        let question = viewModel.currentQuestion
                        
//                        Text("Question \(viewModel.currentQuestionIndex + 1)")
//                            .font(.custom("Nunito-Bold", size: 20))
                        
                        Text(question.questionText)
                            .font(.custom("Nunito-Bold", size: 18))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30)
                            .frame(minHeight: 60, maxHeight: 140)
                            .padding(.bottom, 20)
                        
                        VStack(spacing: 12) {
                            ForEach(0..<question.choices.count, id: \.self) { i in
                                AnswerButtonView(
                                    text: question.choices[i].text,
                                    isSelected: viewModel.selectedChoiceIndex == i
                                ) {
                                    viewModel.selectChoice(at: i)
                                }
                            }
                        }
                        .frame(height: 300)
                        .padding(.horizontal, 30)
                    }
                    else {
                        VStack(spacing: 16) {
                            
                            Text("🎉")
                                .font(.system(size: 50))
                            
                            Text("Your Mimsy Villager is Ready!")
                                .font(.custom("Nunito-Bold", size: 30))
                                .multilineTextAlignment(.center)
                            
                            Text("Meet your villager at home 🏡")
                                .font(.custom("Nunito-Regular", size: 20))
                                .foregroundColor(.gray)
                        }
                    }
                    
                    Spacer()
                }
                .onTapGesture {
                    isTextFieldFocused = false
                }
            }
            
            .safeAreaInset(edge: .bottom) {
                Button(buttonTitle) {
                    handleNext()
                }
                .disabled(isButtonDisabled)
                .font(.custom("Nunito-Bold", size: 20))
                .frame(width: 200)
                .padding(.vertical, 15)
                .background(buttonColor)
                .foregroundColor(.white)
                .clipShape(Capsule())
                .contentShape(Rectangle())
                .frame(maxWidth: .infinity)
                .shadow(color: .black.opacity(0.2), radius: 4, y: 3)
                .padding(.bottom, 40)
            }
            
            .navigationDestination(item: $createdVillager) { villager in
                HomeView(villager: villager)
            }
        }
    }
}

extension QuizView {
    private var buttonTitle: String {
        if step == 0 { return "Start" }
        if step == 1 { return "Continue" }
        if step == 2 { return "Explore" }
        if !viewModel.isQuizComplete { return "Confirm" }
        return "Go to Home"
    }
    
    private var buttonColor: Color {
        viewModel.isQuizComplete ? Color(hex: "FF5E5E") : Color(hex: "2A7C6F")
    }
    
    private var isButtonDisabled: Bool {
        if step == 1 {
            return viewModel.userName.trimmingCharacters(in: .whitespaces).isEmpty
        }
        
        if step > 2 && !viewModel.isQuizComplete {
            return viewModel.selectedChoiceIndex == nil
        }
        
        return false
    }
    
    private func handleNext() {
        if step == 0 {
            AudioManager.shared.playSFX(named: "start.mp3")
            step = 1
            return
        }
        
        if step == 1 {
            isTextFieldFocused = false
            step = 2   // ke intro dulu
            return
        }
        
        if step == 2 {
            step = 3   // baru masuk quiz
            return
        }
        
        if !viewModel.isQuizComplete {
            viewModel.confirmSelection()
            return
        }
        
        if let villager = viewModel.buildVillager() {
            AudioManager.shared.playSFX(named: "finish.mp3")
            createdVillager = villager
        }
    }
}

#Preview {
    QuizView()
}
