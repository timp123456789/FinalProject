//
//  MainTabView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/24/25.
//

import SwiftUI
struct MainTabView: View {
    @State private var selectedTab = "Home"
    @State private var remainingSteps: Double = 0
    @State private var recommendedPlace: PlaceModel? = nil 

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(remainingSteps: $remainingSteps)
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }
                .tag("Home")

            FinalMapView(recommendedPlace: recommendedPlace)
                .tabItem {
                    Image(systemName: "map")
                    Text("Map")
                }
                .tag("Map")

            ListView()
                .tabItem {
                    Image(systemName: "location.fill")
                    Text("List")
                }
                .tag("List")

            LatAndLongView(goal: $remainingSteps, recommendedPlace: $recommendedPlace)
                .tabItem {
                    Image(systemName: "person.crop.circle")
                    Text("Location")
                }
                .tag("Location")
        }
    }
}

#Preview {
    MainTabView()
}
