//
//  AuthViewModel.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 3/1/25.
//

import Foundation
import Firebase
import FirebaseAuth

class AuthViewModel: ObservableObject {
    @Published var isLoggedIn: Bool = Auth.auth().currentUser != nil // Default check for current user

    func login(email: String, password: String, completion: @escaping (Bool, Error?) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                completion(false, error)
            } else {
                self.isLoggedIn = true
                completion(true, nil)
            }
        }
    }

    func logOut() {
        do {
            try Auth.auth().signOut()
            self.isLoggedIn = false
        } catch {
            print("Error signing out: \(error.localizedDescription)")
        }
    }
}
