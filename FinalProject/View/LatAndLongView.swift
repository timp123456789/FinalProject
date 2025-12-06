//
//  LatAndLongView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/4/25.
//

import SwiftUI
import CoreLocation
import FirebaseFirestore
struct LatAndLongView: View {
    @FirestoreQuery(collectionPath: "places") var places: [PlaceModel]
    @StateObject private var locationManager = LocationManager()

    @Binding var goal: Double
    @Binding var recommendedPlace: PlaceModel? 

    var body: some View {
        VStack {
            if let userLoc = locationManager.currentCoordinate {
                let userCLLocation = CLLocation(latitude: userLoc.latitude, longitude: userLoc.longitude)

                List(places) { place in
                    let steps = distanceInSteps(to: place, userLocation: userCLLocation)
                    HStack {
                        Text(place.name)
                            .fontWeight(recommendedPlace?.id == place.id ? .bold : .regular)
                        Spacer()
                        Text(String(format: "%.2f steps", steps))
                            .foregroundColor(recommendedPlace?.id == place.id ? .green : .primary)
                    }
                }
                .onAppear {
                    updateRecommendedPlace(userLocation: userCLLocation)
                }
                .onChange(of: goal) { _ in
                    updateRecommendedPlace(userLocation: userCLLocation)
                }
                .onReceive(locationManager.$currentCoordinate) { newLocation in
                    if let loc = newLocation {
                        let locCL = CLLocation(latitude: loc.latitude, longitude: loc.longitude)
                        updateRecommendedPlace(userLocation: locCL)
                    }
                }
            } else {
                Text("Getting your location...")
            }
        }
    }

    func distanceInSteps(to place: PlaceModel, userLocation: CLLocation) -> Double {
        let placeLocation = CLLocation(latitude: place.latitude, longitude: place.longitude)
        return userLocation.distance(from: placeLocation) * 0.75
    }

    func updateRecommendedPlace(userLocation: CLLocation) {
        guard !places.isEmpty else { return }
        recommendedPlace = places.min(by: { placeA, placeB in
            abs(distanceInSteps(to: placeA, userLocation: userLocation) - goal) <
            abs(distanceInSteps(to: placeB, userLocation: userLocation) - goal)
        })
    }
}

#Preview {
    LatAndLongView(
        goal: .constant(1000),
        recommendedPlace: .constant(nil)
    )
}






