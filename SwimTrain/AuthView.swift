//
//  AuthView.swift
//  SwimTrain
//
//  Created by А on 19/06/2026.
//

import SwiftUI

struct AuthView: View {
    @EnvironmentObject var auth: AuthViewModel

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showPassword: Bool = false
    @State private var showSignUp: Bool = false
    @State private var showForgot: Bool = false
    @State private var forgotEmail: String = ""

    var body: some View {
        ZStack(alignment: .top) {

            Image("SignIn")
                .resizable()
                .scaledToFill()
        

            // Навигация сверху
            HStack {
                Button(action: { }) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(10)
                }
                Spacer()
                HStack(spacing: 8) {
                    Text("Don't have an account?")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.85))
                    Button("Get Started") {
                        showSignUp = true
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 7)
                    .background(.white.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 55)

            VStack {
                Text("Swim")
                    .font(.system(size: 42, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 120)

                Spacer()

                // Белая карточка
                VStack(spacing: 0) {
                    VStack(alignment: .center, spacing: 6) {
                        Text("Welcome Back")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.black)
                        Text("Enter your details below")
                            .font(.system(size: 15))
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 36)
                    .padding(.bottom, 28)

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
                    }
                    .padding(.horizontal, 24)

                    if !auth.errorMessage.isEmpty {
                        Text(auth.errorMessage)
                            .font(.system(size: 13))
                            .foregroundColor(.red)
                            .padding(.top, 10)
                            .padding(.horizontal, 24)
                    }

                    Button(action: {
                        Task { await auth.signIn(email: email, password: password) }
                    }) {
                        ZStack {
                            if auth.isLoading {
                                ProgressView().tint(.white)
                            } else {
                                Text("Sign in")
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
                    .padding(.top, 22)

                    Button("Forgot your password?") {
                        showForgot = true
                    }
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .padding(.top, 14)

                    HStack {
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.gray.opacity(0.25))
                        Text("Or sign in with")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                            .fixedSize()
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.gray.opacity(0.25))
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 22)

                    HStack(spacing: 16) {
                        SocialButton(label: "Google", color: .black) { }
                        SocialButton(label: "Facebook", color: Color(red: 0.23, green: 0.47, blue: 0.93)) { }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 16)
                    .padding(.bottom, 40)
                }
                .background(Color(red: 0.97, green: 0.97, blue: 0.99))
                .clipShape(
                    UnevenRoundedRectangle(
                        topLeadingRadius: 32,
                        bottomLeadingRadius: 0,
                        bottomTrailingRadius: 0,
                        topTrailingRadius: 32
                    )
                )
                .ignoresSafeArea(edges: .bottom)
            }
        }
        .ignoresSafeArea()
        .sheet(isPresented: $showSignUp) {
            SignUpView()
                .environmentObject(auth)
        }
        .alert("Forgot Password", isPresented: $showForgot) {
            TextField("Your email", text: $forgotEmail)
            Button("OK", role: .cancel) { }
        } message: {
            Text("Password reset is not available in offline mode")
        }
    }
}

// MARK: - FloatingTextField
struct FloatingTextField: View {
    let title: String
    @Binding var text: String
    var isSecure: Bool
    var showToggle: Bool = false
    @Binding var isShowing: Bool

    init(title: String, text: Binding<String>, isSecure: Bool,
         showToggle: Bool = false, isShowing: Binding<Bool> = .constant(false)) {
        self.title = title
        self._text = text
        self.isSecure = isSecure
        self.showToggle = showToggle
        self._isShowing = isShowing
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 11))
                .foregroundColor(.gray)
            HStack {
                if isSecure {
                    SecureField("", text: $text)
                } else {
                    TextField("", text: $text)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                if showToggle {
                    Button(action: { isShowing.toggle() }) {
                        Image(systemName: isShowing ? "eye.slash" : "eye")
                            .foregroundColor(.gray)
                    }
                }
            }
            .font(.system(size: 16))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

// MARK: - SocialButton (без иконок — только текст)
struct SocialButton: View {
    let label: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(color)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
        }
    }
}

