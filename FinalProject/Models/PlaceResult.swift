//
//  PlaceResult.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/2/25.
//

import Foundation
import CoreLocation

/// Represents a place selected from Google Places Autocomplete
struct PlaceResult: Identifiable, Hashable {
    /// Unique identifier from Google Places
    let id: String
    
    /// Display name of the place (e.g., "Starbucks")
    let name: String
    
    /// Formatted address (e.g., "123 Main St, Boston, MA 02101")
    let address: String
    
    /// Latitude coordinate
    let latitude: Double
    
    /// Longitude coordinate
    let longitude: Double
    
    /// Convenience property to get a CLLocationCoordinate2D
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    /// Convenience property to get a CLLocation
    var location: CLLocation {
        CLLocation(latitude: latitude, longitude: longitude)
    }
}
