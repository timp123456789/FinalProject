//
//  HealthManager.swift
//  FinalProject
//
//  Created by Timothy Petrik on 11/24/25.
//

import Foundation
import HealthKit
import Observation

@Observable
class HealthManager {
    
    private let healthStore = HKHealthStore()
    var stepCount = 0
    
    func checkAuthorizationStatus(for identifier: HKQuantityTypeIdentifier) -> HKAuthorizationStatus {
        
        guard let quantityType = HKObjectType.quantityType(forIdentifier: identifier) else {
            return .notDetermined
        }
        return healthStore.authorizationStatus(for: quantityType)
        
    }
    func requestAuthorization() async throws {
        guard HKHealthStore.isHealthDataAvailable() else {
            return
        }
        guard let stepType = HKObjectType.quantityType(forIdentifier: .stepCount) else {
            return
        }
        try await healthStore.requestAuthorization(toShare: [], read: [stepType])
    }
    
    
    func fetchSteps(start: Date, end: Date) {
        
        guard let stepType = HKQuantityType.quantityType(forIdentifier: .stepCount) else {
            return
        }
        
        let predicate = HKQuery.predicateForSamples(
            withStart: start,
            end: end,
            options: .strictStartDate)
        
//        let query = HKStatisticsQuery(
//            quantityType: stepType,
//            quantitySamplePredicate: predicate,
//            options: .cumulativeSum) { _, result, _ in
//
//                DispatchQueue.main.async {
//                    if let quantity = result?.sumQuantity() {
//                        let steps = Int(quantity.doubleValue(for: HKUnit.count()))
//                        self.stepCount = steps
//                    }
//                }
//            }
        
        let query = HKStatisticsQuery(
            quantityType: stepType,
            quantitySamplePredicate: predicate,
            options: .cumulativeSum
        ) { _, result, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Steps query error: \(error.localizedDescription)")
                    return
                }
                guard let quantity = result?.sumQuantity() else {
                    print("No sum quantity returned (no data for range or query issue).")
                    self.stepCount = 0
                    return
                }
                self.stepCount = Int(quantity.doubleValue(for: .count()))
            }
        }
        healthStore.execute(query)
    }
}
