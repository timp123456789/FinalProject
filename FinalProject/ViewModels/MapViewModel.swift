//
//  MapViewModel.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/3/25.
//

import Foundation
import CoreLocation
import MapKit
internal import Combine

class MapViewModel: NSObject, CLLocationManagerDelegate {
    
    var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 42.335, longitude: -71.168), // Example: Boston College
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    var locationManager: CLLocationManager?
    
    func ChechIfLocationServicesAreEnabled() {
        if CLLocationManager.locationServicesEnabled() {
            locationManager = CLLocationManager()
            locationManager!.delegate = self
            
        } else {
            print("Show an elert letting them know this is off and go turn it on.")
        }
        
    }
    func checkLocationAuthorization() {
        guard let locationManager = locationManager else { return }
        
        switch locationManager.authorizationStatus {
            case .notDetermined:
                locationManager.requestWhenInUseAuthorization()
            case .restricted:
                print("We cannot determine location based on parental controls")
            case .denied:
                print("User denied access to location, we need to request access in setting")
            case .authorizedAlways, .authorizedWhenInUse:
                print("User authorized access to location")
            region = MKCoordinateRegion(center: locationManager.location!.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
            @unknown default:
                print("default case")
        }
    }
    
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        ChechIfLocationServicesAreEnabled()
    }
    
}
