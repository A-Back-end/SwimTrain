//
//  SignUpView.swift
//  SwimTrain
//
//  Created by А on 19/06/2026.
//

import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var auth: AuthViewModel
    @Environment(\.dismiss) var dismiss

    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.97, blue: 0.99).ignoresSafeArea()

            VStack(spacing: 20) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                            .padding(10)
                            .background(Color.gray.opacity(0.1))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                VStack(spacing: 6) {
                    Text("Create Account")
                        .font(.system(size: 28, weight: .bold))
                    Text("Join thousands of swimmers")
                        .font(.system(size: 15))
                        .foregroundColor(.gray)
                }

                VStack(spacing: 14) {
                    FloatingTextField(
                        title: "Email Address",
                        text: $email,
                        isSecure: false
                    )
                    FloatingTextField(
                        title: "Password",
                        text: $password,
                        isSecure: !showPassword,
                        showToggle: true,
                        isShowing: $showPassword
                    )
                    FloatingTextField(
                        title: "Confirm Password",
                        text: $confirmPassword,
                        isSecure: true
                    )
                }
                .padding(.horizontal, 24)

                if !auth.errorMessage.isEmpty {
                    Text(auth.errorMessage)
                        .font(.system(size: 13))
                        .foregroundColor(.red)
                        .padding(.horizontal, 24)
                }

                Button(action: {
                    guard password == confirmPassword else {
                        auth.errorMessage = "Passwords don't match"
                        return
                    }
                    Task { await auth.signUp(email: email, password: password) }
                }) {
                    ZStack {
                        if auth.isLoading {
                            ProgressView().tint(.white)
                        } else {
                            Text("Create Account")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.35, green: 0.3, blue: 0.95),
                                Color(red: 0.75, green: 0.4, blue: 0.85)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .disabled(auth.isLoading)
                .padding(.horizontal, 24)

                Spacer()
            }
        }
    }
}
