//
//  MainTabView.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/26/25.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        NavigationView {
            TabView {
                // Home Page View Tab
                HomePageView()
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }

                // Collect Page View Tab
                CollectsPageView()
                    .tabItem {
                        Label("Collect", systemImage: "star.fill")
                    }

                // Create an Activity Button (+) directs to CreateActivityView
                NavigationLink(destination: CreateActivityView()) {
                    Text("+")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Color.green)
                        .clipShape(Circle())
                        .padding(.bottom, 10)
                }
                .tabItem {
                    Label("", systemImage: "plus.circle.fill")
                }

                // Message Page View Tab
                MessagePageView()
                    .tabItem {
                        Label("Message", systemImage: "message.fill")
                    }

                // Profile Page View Tab
                ProfilePageView()
                    .tabItem {
                        Label("Profile", systemImage: "person.crop.circle.fill")
                    }
            }
            .accentColor(.black)  // Accent color for selected tab
        }
    }
}

struct MainTabView_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
