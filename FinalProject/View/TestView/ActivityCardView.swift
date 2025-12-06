//
//  ActivityCardView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/24/25.
//

import SwiftUI

struct Activity: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let image: String
    let amount: String
}

struct ActivityCardView: View {
    // This is an input model; do not use @State here.
    let activity: Activity
    @State private var goalSteps = "10000"
    @State private var goalStep = ""
    @FocusState private var textFieldIsFocused: Bool
    var body: some View {
        VStack(alignment: .leading) {
            Spacer()
            HStack(alignment: .top) {
                VStack(alignment: .leading) {
                    Text(activity.title)
                        .font(.largeTitle)
                    Text("\(activity.subtitle) \(goalSteps)")
                        .font(.title2)
                }
                
                Image(systemName: activity.image)
                    .resizable().scaledToFit()
                    .frame(width: 50, height: 65)
                    .foregroundStyle(.blue)
                
            }
            Spacer()
            Text("Goal Steps:")
                .font(.largeTitle)
            
            HStack {
                TextField("", text: $goalStep)
                    .font(.title2)
                    .textFieldStyle(.roundedBorder)
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(.gray, lineWidth: 1)
                    }
                    .frame(width: 200, height: 40)
                    .autocorrectionDisabled()
                    .focused($textFieldIsFocused)
                Button {
                    goalSteps = goalStep
                    goalStep = ""
                    textFieldIsFocused = false
                } label: {
                    Image(systemName: "checkmark")
                }
                .bold()
                .font(.title2)
                .disabled(goalStep.isEmpty)
            }
            Spacer()
        }
    }
}

#Preview {
    ActivityCardView(activity: Activity(id: 0, title: "Steps", subtitle: "Goal:", image: "figure.walk", amount: "6,546"))
}
