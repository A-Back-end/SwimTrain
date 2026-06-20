//
//  AuthViewModel.swift
//  SwimTrain
//
//  Created by А on 19/06/2026.
//

import SwiftUI
import Combine

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""

    private let defaults = UserDefaults.standard

    init() {
        isLoggedIn = defaults.bool(forKey: "isLoggedIn")
    }

    func signIn(email: String, password: String) async {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Fill in all fields"
            return
        }
        isLoading = true
        errorMessage = ""

        try? await Task.sleep(nanoseconds: 1_000_000_000)

        let savedEmail = defaults.string(forKey: "userEmail") ?? ""
        let savedPassword = defaults.string(forKey: "userPassword") ?? ""

        if email == savedEmail && password == savedPassword {
            defaults.set(true, forKey: "isLoggedIn")
            isLoggedIn = true
        } else {
            errorMessage = "Wrong email or password"
        }
        isLoading = false
    }

    func signUp(email: String, password: String) async {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Fill in all fields"
            return
        }
        guard password.count >= 6 else {
            errorMessage = "Password must be 6+ characters"
            return
        }
        isLoading = true
        errorMessage = ""

        try? await Task.sleep(nanoseconds: 1_000_000_000)

        defaults.set(email, forKey: "userEmail")
        defaults.set(password, forKey: "userPassword")
        defaults.set(true, forKey: "isLoggedIn")
        isLoggedIn = true
        isLoading = false
    }

    func signOut() {
        defaults.set(false, forKey: "isLoggedIn")
        isLoggedIn = false
    }
}

