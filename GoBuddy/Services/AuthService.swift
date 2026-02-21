//
//  AuthService.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/24/25.
//

import Firebase
import FirebaseAuth

class AuthService {
    static let shared = AuthService() // Singleton pattern

    // Sign up method
    func signUp(email: String, password: String, completion: @escaping (Bool, Error?) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
            if let error = error {
                print("Error creating user: \(error.localizedDescription)")  // Add this line to print the error
                completion(false, error)
                return
            }
            completion(true, nil)
        }
    }


    // Login method
    func login(email: String, password: String, completion: @escaping (Bool, Error?) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
            if let error = error {
                completion(false, error)
                return
            }
            completion(true, nil)
        }
    }

    // Password reset method
    func resetPassword(email: String, completion: @escaping (Bool, Error?) -> Void) {
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error = error {
                completion(false, error)
                return
            }
            completion(true, nil)
        }
    }
}
