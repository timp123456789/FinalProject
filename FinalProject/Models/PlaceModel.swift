//
//  PlaceModel.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/1/25.
//

import Foundation
import FirebaseFirestore

struct PlaceModel: Codable, Identifiable, Equatable {
    @DocumentID var id: String?
    var name = ""
    var university = ""
    var address = ""
    var latitude = 0.0
    var longitude = 0.0
}

extension PlaceModel {
    static var preview: PlaceModel {
        let newPlace = PlaceModel()
        return newPlace
        
    }
}
extension PlaceModel {
    static let mock = PlaceModel(
        id: "123",
        name: "Test Location",
        university: "BC",
        latitude: 42.335,
        longitude: -71.168
    )
}
