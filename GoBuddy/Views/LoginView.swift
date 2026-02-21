//
//  LoginView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/24/25.
//

import SwiftUI
import Firebase

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @State private var isLoggedIn = false // Control navigation on successful login
    
    var body: some View {
        NavigationView {
            VStack {
                // Logo placeholder
                Text("Logo Here")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding()

                // Sign-in text
                Text("Sign In")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top, 10)

                // Email input field
                TextField("Email or Phone Number", text: $email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                // Password input field
                SecureField("Password", text: $password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                // Error message display
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                }

                // Sign-in button
                Button(action: {
                    loginUser()
                }) {
                    Text("Sign In")
                        .frame(width: 200, height: 50)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding()

                // Create Account and Forgot Password buttons
                HStack {
                    NavigationLink(destination: CreateAccountView()) {
                        Text("Create an Account")
                            .foregroundColor(.blue)
                            .font(.subheadline)
                    }

                    Spacer()

                    NavigationLink(destination: Text("Forgot Password View")) {
                        Text("Forgot Password?")
                            .foregroundColor(.blue)
                            .font(.subheadline)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)

                // Redirect to ProfilePageView after login if successful
                NavigationLink("", destination: ProfilePageView(), isActive: $isLoggedIn)
                    .hidden()  // This makes the link invisible but functional
            }
            .padding()
        }
    }

    func loginUser() {
        AuthService.shared.login(email: email, password: password) { success, error in
            if success {
                // If login is successful, set isLoggedIn to true to trigger navigation
                isLoggedIn = true
                print("Login successful for user: \(email)")
            } else {
                errorMessage = error?.localizedDescription ?? "Unknown error"
            }
        }
    }
}
