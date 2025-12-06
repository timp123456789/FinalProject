//
//  RecommendationViewModel.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/5/25.
//

import SwiftUI
import CoreLocation
import FirebaseFirestore
internal import Combine 

final class PlaceRecommendationViewModel: ObservableObject {
    @Published var places: [PlaceModel] = []
    @Published var recommendedPlace: PlaceModel? = nil
    
    @Published var goal: Double = 10000

    func updateRecommendedPlace(goal: Double, userLocation: CLLocation, places: [PlaceModel]) {
        guard !places.isEmpty else {
            recommendedPlace = nil
            return
        }
        
        self.places = places
        
        recommendedPlace = places.min(by: { placeA, placeB in
            abs(distance(to: placeA, from: userLocation) - goal) <
            abs(distance(to: placeB, from: userLocation) - goal)
        })
    }

    private func distance(to place: PlaceModel, from userLocation: CLLocation) -> Double {
        let loc = CLLocation(latitude: place.latitude, longitude: place.longitude)
        return userLocation.distance(from: loc) * 0.75 // convert meters to steps
    }
}

