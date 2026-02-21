//
//  GoBuddyApp.swift
//  GoBuddy
//
//  Created by Chenyu Wang on 2/23/25.
//

import SwiftUI
import FirebaseCore


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}

@main
struct GoBuddyApp: App {
    // register app delegate for Firebase setup
      @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate


    
    var body: some Scene {
        WindowGroup {
            // Always show HomePageView
            MainTabView()
        }
    }
}

