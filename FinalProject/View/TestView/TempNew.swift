//
//  TempNew.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/3/25.
//

import SwiftUI
import MapKit

struct MapWithButtonView: View {
    @State private var mapViewModel = MapViewModel()
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 42.335, longitude: -71.168),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )

    var body: some View {
        VStack(spacing: 20) {

            Map(position: $cameraPosition) {
                Marker("Example Location", coordinate: CLLocationCoordinate2D(latitude: 42.335, longitude: -71.168))
                UserAnnotation()
            }
            .mapControls {
                MapUserLocationButton()
                MapCompass()
            }
            .frame(height: 500)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
            .shadow(radius: 4)
            .onAppear {
                mapViewModel.ChechIfLocationServicesAreEnabled()
            }


            Button("Generate") {
                print("Generate tapped")
            }
            .font(.title2)
            .buttonStyle(.borderedProminent)

            Spacer() 
        }
        .padding()
    }
}

#Preview {
    MapWithButtonView()
}
