//
//  ProfilePageView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/26/25.
//

import SwiftUI
import Firebase
import FirebaseAuth

struct ProfilePageView: View {
    @State private var isLoggedIn = Auth.auth().currentUser != nil  // Check if user is logged in
    
    var body: some View {
        NavigationView {
            VStack {
                if let user = Auth.auth().currentUser {
                    // Profile Section
                    HStack {
                        Image(systemName: "person.circle.fill") // Placeholder for user image
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundColor(.gray)
                            .padding()
                        
                        VStack(alignment: .leading) {
                            Text(user.displayName ?? "Profile Name")
                                .font(.title)
                                .fontWeight(.bold)
                            Text("@\(user.email ?? "username")")
                                .foregroundColor(.gray)
                                .padding(.top, 2)
                            Text("#bio for profile")
                                .foregroundColor(.gray)
                                .padding(.top, 2)
                            
                            HStack {
                                Text("# followers")
                                Text("# following")
                                Text("# Likes")
                            }
                            .padding(.top, 5)
                            .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    
                    // Log Out Button
                    Button(action: {
                        logOut()  // Handle logout action
                    }) {
                        Text("Log Out")
                            .foregroundColor(.red)
                            .padding()
                    }
                    
                    // Display Posts Section
                    Text("Posts")
                        .font(.title2)
                        .padding(.top, 20)
                    
                    // Image grid (for Posts only)
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                            ForEach(0..<6, id: \.self) { _ in
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(height: 150)
                                    .cornerRadius(10)
                            }
                        }
                        .padding(.horizontal)
                    }
                } else {
                    // If the user is not logged in, show the Login button
                    NavigationLink(destination: LoginView()) {
                        Text("Login")
                            .foregroundColor(.blue)
                            .padding()
                    }
                }
                
                Spacer()
            }
            .navigationBarTitle("Profile", displayMode: .inline)
            .navigationBarBackButtonHidden(true)  // Prevent multiple back buttons from appearing
            .onAppear {
                // Check the user status every time the profile page appears
                isLoggedIn = Auth.auth().currentUser != nil
            }
        }
    }
    
    private func logOut() {
        do {
            try Auth.auth().signOut()
            // Refresh the state after logging out
            isLoggedIn = false
        } catch {
            print("Error signing out: \(error.localizedDescription)")
        }
    }
}

struct ProfilePageView_Previews: PreviewProvider {
    static var previews: some View {
        ProfilePageView()
    }
}
