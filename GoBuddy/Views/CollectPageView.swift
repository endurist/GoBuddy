//
//  CollectPageView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/26/25.
//

import SwiftUI

struct CollectsPageView: View {
    @State private var selectedTab = 0  // 0 for Collects, 1 for Likes
    
    var body: some View {
        VStack {
            // Tab buttons (Collects, Likes)
            HStack {
                Button(action: {
                    selectedTab = 0
                }) {
                    Text("Collects")
                        .fontWeight(selectedTab == 0 ? .bold : .regular)
                        .foregroundColor(selectedTab == 0 ? .black : .gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                
                Button(action: {
                    selectedTab = 1
                }) {
                    Text("Likes")
                        .fontWeight(selectedTab == 1 ? .bold : .regular)
                        .foregroundColor(selectedTab == 1 ? .black : .gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .background(Color.gray.opacity(0.1))
            
            // Display content based on selected tab
            if selectedTab == 0 {
                // Display Collects
                Text("Posts You Collected")
                    .font(.title2)
                    .padding(.top, 20)
                
                // Image grid (for Collects)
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
            } else if selectedTab == 1 {
                // Display Likes
                Text("Posts You Liked")
                    .font(.title2)
                    .padding(.top, 20)
                
                // Image grid (for Likes)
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
            }
            
            Spacer()
        }
        .navigationBarTitle("Collects", displayMode: .inline)
        .navigationBarBackButtonHidden(true)  // Prevent multiple back buttons from appearing
    }
}

struct CollectsPageView_Previews: PreviewProvider {
    static var previews: some View {
        CollectsPageView()
    }
}
