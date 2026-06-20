//
//  ContentView1.swift
//  SwimTrain
//
//  Created by А on 18/06/2026.
//

//
//  ContentView.swift
//  SwimTrain
//
//  Created by А on 17/06/2026.
//

import SwiftUI


struct ContentView: View {
    @StateObject var auth = AuthViewModel()
    @State private var showSignIn = false
    
    var body: some View {
        ZStack(alignment: .top) {
            
            // Фоновое изображение пловца
            Image("Background")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
            
            // Затемнение снизу для читаемости текста на фото (по желанию)
            VStack {
                Spacer()
                LinearGradient(
                    colors: [.clear, Color.black.opacity(0.4)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 200)
            }
            .edgesIgnoringSafeArea(.all)
            
            VStack {
                // Лого "Swim"
                HStack(spacing: 10) {
                    Image(systemName: "figure.open.water.swim")
                        .font(.system(size: 28))
                        .foregroundColor(.white)
                    Text("Train")
                        .font(.system(size: 32, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(.top, 60)
                
                Spacer()
                
                // Тёмная карточка снизу
                VStack(spacing: 16) {
                    VStack(spacing: 4) {
                        Text("Swim with Precision")
                            .font(.system(size: 24, weight: .bold))
                        Text("Train for Success")
                            .font(.system(size: 24, weight: .bold))
                    }
                    .foregroundColor(.white)
                    
                    Text("Swim smarter with personalized\ntraining plans tailored.")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        // действие при нажатии
                    }) {
                        HStack(spacing: 6) {
                            Text("Get Started")
                                .font(.system(size: 17, weight: .semibold))
                            Image(systemName: "chevron.right.2")
                                .font(.system(size: 14, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                colors: [Color(red: 0.3, green: 0.6, blue: 0.95), Color(red: 0.15, green: 0.45, blue: 0.85)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 28))
                    }
                    .padding(.horizontal, 32)
                    
                    HStack{
                        Text("Already have an account?")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                            .padding(.top, 4)
                        
                        Button(action: {
                            showSignIn = true
                        }) {
                            Text("Sign In")
                                .font(.system(size: 14))
                            
                        }
                        .sheet(isPresented: $showSignIn) {
                            AuthView()
                                .environmentObject(auth)
                        }
                    }
                }
                .padding(.vertical, 40)
                .background(Color(red: 0.05, green: 0.1, blue: 0.15).opacity(0.95))
                .clipShape(
                    UnevenRoundedRectangle(
                        topLeadingRadius: 32,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: 32
                    )
                )
            }
            .edgesIgnoringSafeArea(.bottom)
        }
        .edgesIgnoringSafeArea(.all)
    }
}

#Preview {
    ContentView()
}
