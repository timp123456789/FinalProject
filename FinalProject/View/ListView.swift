//
//  ListView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 12/1/25.
//


import SwiftUI
import FirebaseAuth
import FirebaseFirestore

struct ListView: View {
    @FirestoreQuery(collectionPath: "places") var places: [PlaceModel]
    @State private var sheetIsPresented = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List(places) { place in
                NavigationLink {
                    DetailView(places: place)
                } label: {
                    VStack(alignment: .leading) {
                        Text(place.name)
                            .font(.title)
                        Text(place.address)
                            .font(.title2)
                            .foregroundStyle(.secondary)
                        
                    }
                }
                .swipeActions {
                    Button("", systemImage: "trash", role: .destructive) {
                        PlaceViewModel.deletePlace(place: place)
                    }
                }
            }
            .listStyle(.plain)
            .navigationBarBackButtonHidden()
            .navigationTitle(Text("Locations:"))
            
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Sign Out") {
                        do {
                            try Auth.auth().signOut()
                            dismiss()
                        } catch {
                            print("😡 Error: Could not Sign Out!")
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "plus") {
                        sheetIsPresented.toggle()
                    }
                }
            }
        }
        .sheet(isPresented: $sheetIsPresented) {
            NavigationStack {
                DetailView(places: PlaceModel())
            }
        }
    }
}

#Preview {
    ListView()
}
