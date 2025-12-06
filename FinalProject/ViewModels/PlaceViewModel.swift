//
//  PlaceViewModel.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/1/25.
//

import Foundation
import FirebaseFirestore


@Observable
class PlaceViewModel {
    
    static func savePlace(place: PlaceModel) async -> String? {
        let db = Firestore.firestore()
        
        
        if let id = place.id {
            do {
                try db.collection("places").document(id).setData(from: place)
                print("🥹Data uploaded successfully")
                return id
            } catch {
                print("😡Could not update data in 'places' \(error.localizedDescription)")
                return id
            }
        } else {
            do {
                let docRef = try db.collection("places").addDocument(from: place)
                print("🥹Data added successfully")
                return docRef.documentID
            } catch {
                print("😡Could not update data in 'places' \(error.localizedDescription)")
                return nil
            }
        }
    }
    static func deletePlace(place: PlaceModel) {
        let db = Firestore.firestore()
        guard let id = place.id else {
            print("No Place ID")
            return
        }
        
        do {
            try db.collection("places").document(id).delete()
        } catch {
            print("Error: could not delete place")
        }
    }
}

