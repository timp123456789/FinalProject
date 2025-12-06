//
//  FinalMapView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/4/25.
//

import SwiftUI
import MapKit
import FirebaseFirestore
struct FinalMapView: View {
    @FirestoreQuery(collectionPath: "places") var places: [PlaceModel]
    @StateObject private var locationManager = LocationManager()
    @State private var cameraPosition: MapCameraPosition = .automatic

    var recommendedPlace: PlaceModel? 

    var body: some View {
        VStack {
            Map(position: $cameraPosition) {
                if let userCoordinate = locationManager.currentCoordinate {
                    Annotation("You", coordinate: userCoordinate) {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 16, height: 16)
                            .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    }
                }

                ForEach(places) { place in
                    Marker(place.name, coordinate: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude))
                        .tint(.red)
                }

                if let recommended = recommendedPlace {
                    Marker(recommended.name,
                           coordinate: CLLocationCoordinate2D(latitude: recommended.latitude, longitude: recommended.longitude))
                        .tint(.green)
                }
            }
            .ignoresSafeArea()
            .onAppear { updateCameraPosition() }
        }
    }

    private func updateCameraPosition() {
        if let recommended = recommendedPlace {
            cameraPosition = .region(MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: recommended.latitude, longitude: recommended.longitude),
                latitudinalMeters: 1000,
                longitudinalMeters: 1000
            ))
        }
    }
}

#Preview {
    FinalMapView(recommendedPlace: .mock)
}
