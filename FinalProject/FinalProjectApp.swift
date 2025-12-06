//
//  FinalProjectApp.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/24/25.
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
struct FinalProjectApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
//    @StateObject var manager = HealthManager()
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
    init() {
        GooglePlacesConfig.configure()
    }
}
