//
//  MessagePageView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/26/25.
//

import SwiftUI

struct MessagePageView: View {
    @State private var selectedTab = 0  // To handle the tab selection (Likes, Request, Comments)
    
    var body: some View {
        VStack {
            // Tab buttons (Likes, Request, Comments)
            HStack {
                Button(action: {
                    selectedTab = 0
                }) {
                    Text("Likes")
                        .fontWeight(selectedTab == 0 ? .bold : .regular)
                        .foregroundColor(selectedTab == 0 ? .black : .gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                
                Button(action: {
                    selectedTab = 1
                }) {
                    Text("Request")
                        .fontWeight(selectedTab == 1 ? .bold : .regular)
                        .foregroundColor(selectedTab == 1 ? .black : .gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                
                Button(action: {
                    selectedTab = 2
                }) {
                    Text("Comments")
                        .fontWeight(selectedTab == 2 ? .bold : .regular)
                        .foregroundColor(selectedTab == 2 ? .black : .gray)
                        .frame(maxWidth: .infinity)
                        .padding()
                }
            }
            .background(Color.gray.opacity(0.1))
            
            // Display different content based on selected tab
            if selectedTab == 0 {
                // Display Likes
                List {
                    ForEach(0..<6, id: \.self) { index in
                        HStack {
                            Image(systemName: "person.circle.fill") // Placeholder for user image
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.gray)
                                .padding()
                            
                            VStack(alignment: .leading) {
                                Text("User Name \(index)")  // Placeholder for user name
                                    .font(.headline)
                                Text("Some message preview...")  // Placeholder for message preview
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Text("08:43") // Placeholder for message timestamp
                                .font(.footnote)
                                .foregroundColor(.gray)
                                .padding(.trailing)
                        }
                        .padding(.vertical, 5)
                    }
                }
            } else if selectedTab == 1 {
                // Display Requests (for now showing the same list as Likes)
                List {
                    ForEach(0..<6, id: \.self) { index in
                        HStack {
                            Image(systemName: "person.circle.fill") // Placeholder for user image
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.gray)
                                .padding()
                            
                            VStack(alignment: .leading) {
                                Text("User Name \(index)")  // Placeholder for user name
                                    .font(.headline)
                                Text("Some message preview...")  // Placeholder for message preview
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Text("08:43") // Placeholder for message timestamp
                                .font(.footnote)
                                .foregroundColor(.gray)
                                .padding(.trailing)
                        }
                        .padding(.vertical, 5)
                    }
                }
            } else if selectedTab == 2 {
                // Display Comments (for now showing the same list as Likes)
                List {
                    ForEach(0..<6, id: \.self) { index in
                        HStack {
                            Image(systemName: "person.circle.fill") // Placeholder for user image
                                .resizable()
                                .frame(width: 50, height: 50)
                                .foregroundColor(.gray)
                                .padding()
                            
                            VStack(alignment: .leading) {
                                Text("User Name \(index)")  // Placeholder for user name
                                    .font(.headline)
                                Text("Some message preview...")  // Placeholder for message preview
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            Spacer()
                            
                            Text("08:43") // Placeholder for message timestamp
                                .font(.footnote)
                                .foregroundColor(.gray)
                                .padding(.trailing)
                        }
                        .padding(.vertical, 5)
                    }
                }
            }
            
            Spacer()
        }
        .navigationBarTitle("Chat Page", displayMode: .inline)
        .navigationBarBackButtonHidden(true)  // Prevent multiple back buttons from appearing
    }
}

struct MessagePageView_Previews: PreviewProvider {
    static var previews: some View {
        MessagePageView()
    }
}
