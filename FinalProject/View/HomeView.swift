//
//  HomeView.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/24/25.
//

import SwiftUI
import HealthKit
struct HomeView: View {
    
    @State private var healthManager = HealthManager()
    @State private var startDate: Date = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
    @State private var endDate: Date = Date()
    @State private var goalSteps: Int? = nil
    @State private var goalSteps2: Int? = nil
    @FocusState private var textFieldIsFocused: Bool
    @Binding var remainingSteps: Double
    var body: some View {
        VStack(spacing: 20) {
            Text("Step Goal")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
            Text("\(goalSteps ?? 0)")
                .font(.system(size: 50, weight: .bold))
                .foregroundStyle(Color(.systemGreen))
            Text("Step Count")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(.gray)
            Text("\(healthManager.stepCount)")
                .font(.system(size: 50, weight: .bold))
                .foregroundStyle(Color(.systemBlue))
            if goalSteps ?? 0 < healthManager.stepCount {
                Text("You've met your goal!")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(.purple)
            }
            Divider()
            DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
            DatePicker("End Date", selection: $endDate, in: startDate...Date(), displayedComponents: .date)
            Button("Fetch Steps") {
                healthManager.fetchSteps(start: startDate, end: endDate)
                updateRemainingSteps()
            }
            .buttonStyle(.glassProminent)
            .padding(.top)
            HStack {
                TextField("Enter Your Step Goal", value: $goalSteps2, format: .number)
                    .font(.title2)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.numberPad)
                    .focused($textFieldIsFocused)
                Button {
                    updateRemainingSteps()
                    goalSteps = goalSteps2
                    textFieldIsFocused = false
                    goalSteps2 = nil
                    
                } label: {
                    Image(systemName: "checkmark")
                }
                .bold()
                .font(.title2)
                .disabled(goalSteps2 == nil)
            }
            Spacer()
        }
        .padding()
        .task {
            await requestHealthAuthorization()
            updateRemainingSteps()
        }
    }
    private func updateRemainingSteps() {
        let goal = Double(goalSteps ?? 0)
        let stepsTaken = Double(healthManager.stepCount)
        remainingSteps = max(goal - stepsTaken, 0) // prevent negative
        print("Remaining steps updated:", remainingSteps)
    }
    private func requestHealthAuthorization() async {
        do {
            try await healthManager.requestAuthorization()
            healthManager.fetchSteps(start: startDate, end: endDate)
            updateRemainingSteps()
        } catch {
            print("HealthKit authorization error:", error)
        }
    }
}
#Preview {
    HomeView(remainingSteps: .constant(1000))
}


