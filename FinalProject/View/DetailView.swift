//
//  DetailView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/1/25.
//

import SwiftUI
import MapKit

struct DetailView: View {
    @State var places: PlaceModel
    @State private var selectedPlace: PlaceResult?
    @Environment(\.dismiss) private var dismiss
    private let mapDimension = 750.0
    
    private var mapCameraPosition: MapCameraPosition {
        return .region(
            MKCoordinateRegion(
                center: selectedPlace?.coordinate ?? CLLocationCoordinate2D(),
                latitudinalMeters: mapDimension,
                longitudinalMeters: mapDimension
            )
        )
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Location Name:").bold()
            
            TextField("Location name", text: $places.name)
                .textFieldStyle(.roundedBorder)
                .padding(.bottom)
            
            HStack {
                Text(places.university)
                
                PlaceSearchButton("Location Search") { place in
                    selectedPlace = place
                    places.university = place.name
                    places.address = place.address
                    places.latitude = place.latitude
                    places.longitude = place.longitude
                }
                .buttonStyle(.glassProminent)
                
            }
            
            Spacer()
            
            if let place = selectedPlace {
                Map(position: .constant(mapCameraPosition)) {
                    Marker(
                        places.name,
                        coordinate: CLLocationCoordinate2D(latitude: places.latitude, longitude: places.longitude)
                    )
                    
                    UserAnnotation()
                }
                .mapControls {
                    MapUserLocationButton()
                    MapCompass()
                }
            }
            
            
        }
        .padding()
        .font(.title2)
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel", systemImage: "xmark") {
                    dismiss()
                }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save", systemImage: "checkmark") {
                    Task {
                        let id = await PlaceViewModel.savePlace(place: places)
                        if id == nil {
                            print("😡 ERROR: Save on DetailView did not work")
                        } else {
                            dismiss()
                        }
                    }
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(places: PlaceModel(name: "Golden Eagles", university: "Boston College"))
    }
}
