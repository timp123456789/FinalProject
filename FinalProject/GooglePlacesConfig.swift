//
//  GooglePlacesConfig.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/2/25.
//

import Foundation
import GooglePlacesSwift

enum GooglePlacesConfig {
    static func configure() {
        let _ = PlacesClient.provideAPIKey(Secrets.googleMapsAPIKey)
    }
}
