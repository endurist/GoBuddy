//
//  CreateAccountView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/24/25.
//

import SwiftUI

struct CreateAccountView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var reenteredPassword = ""
    @State private var errorMessage = ""
    @State private var isAccountCreated = false  // State to track if the account is created

    var body: some View {
        VStack {
            // Logo placeholder
            Text("Logo Here")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding()

            // Title for Create Account page
            Text("Create Account")
                .font(.title)
                .fontWeight(.bold)
                .padding(.top, 10)

            // First and Last name fields
            HStack {
                TextField("First Name", text: $firstName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                TextField("Last Name", text: $lastName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)
            }

            // Email input field
            TextField("Email or Phone Number", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Password input field
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Re-enter password input field
            SecureField("Re-enter Password", text: $reenteredPassword)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            // Display error message if necessary
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            }

            // Display success message if account is created
            if isAccountCreated {
                Text("User Created Successfully!")
                    .foregroundColor(.green)
                    .font(.headline)
                    .padding()
            }

            // Create Account button
            Button(action: {
                createAccount()
            }) {
                Text("Create Account")
                    .frame(width: 200, height: 50)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding()

            // Back to Login link
            NavigationLink(destination: LoginView()) {
                Text("Back to Login")
                    .foregroundColor(.blue)
                    .font(.subheadline)
            }
            .padding(.top, 10)
        }
        .padding()
    }

    func createAccount() {
        // Validate the inputs
        guard !firstName.isEmpty, !lastName.isEmpty, !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please fill out all fields."
            return
        }
        guard password == reenteredPassword else {
            errorMessage = "Passwords do not match."
            return
        }
        
        // Call AuthService to create the account
        AuthService.shared.signUp(email: email, password: password) { success, error in
            if success {
                // Account created successfully, show success message
                errorMessage = ""
                isAccountCreated = true
            } else {
                // Show error message if account creation fails
                errorMessage = error?.localizedDescription ?? "Unknown error"
                isAccountCreated = false
            }
        }
    }
}

struct CreateAccountView_Previews: PreviewProvider {
    static var previews: some View {
        CreateAccountView()
    }
}
