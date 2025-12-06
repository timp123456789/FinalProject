//
//  TestNew.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/4/25.
//

import SwiftUI
import MapKit
import FirebaseFirestore

struct FinalMapView2: View {
    @FirestoreQuery(collectionPath: "places") var places: [PlaceModel]

    @State private var cameraPosition: MapCameraPosition = .automatic
    @StateObject private var locationManager = LocationManager()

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
                    if place.latitude != 0 && place.longitude != 0 {
                        Marker(
                            place.name.isEmpty ? place.university : place.name,
                            coordinate: CLLocationCoordinate2D(
                                latitude: place.latitude,
                                longitude: place.longitude
                            )
                        )
                        .tint(.red)
                    }
                }
            }
            .frame(height: 550)
            .mapStyle(.standard(pointsOfInterest: .all))
            .mapControls {
                MapCompass()
                MapScaleView()
            }
            Button("Refresh") {
                //Todo
            }
            .bold()
            .font(.largeTitle)
            .buttonStyle(.glassProminent)
        }
        .onChange(of: places) {
            updateCameraPosition()
        }
        .onAppear {
            updateCameraPosition()
            
        }
        .padding()
    }

    private func updateCameraPosition() {
        let validTeams = places.filter { $0.latitude != 0 && $0.longitude != 0 }
        guard !validTeams.isEmpty else { return }

        if validTeams.count == 1 {
            let place = validTeams[0]
            cameraPosition = .region(MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: place.latitude, longitude: place.longitude),
                latitudinalMeters: 10000,
                longitudinalMeters: 10000
            ))
            return
        }

        let latitudes = validTeams.map { $0.latitude }
        let longitudes = validTeams.map { $0.longitude }

        let minLat = latitudes.min()!
        let maxLat = latitudes.max()!
        let minLong = longitudes.min()!
        let maxLong = longitudes.max()!

        let centerLat = (minLat + maxLat) / 2
        let centerLong = (minLong + maxLong) / 2

        let latDelta = max((maxLat - minLat) * 1.4, 0.05)
        let longDelta = max((maxLong - minLong) * 1.4, 0.05)

        cameraPosition = .region(MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: centerLat, longitude: centerLong),
            span: MKCoordinateSpan(latitudeDelta: latDelta, longitudeDelta: longDelta)
        ))
    }
}


#Preview {
    FinalMapView2()
}
