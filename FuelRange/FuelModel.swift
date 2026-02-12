//
//  FuelModel.swift
//  FuelRange
//
//  Created by Ritesh Chhetri on 12/02/26.
//
import Foundation

struct FuelState {
    var tankCapacityLiters: Double
    var learnedMileage: Double   // km per liter
    var distanceSinceRefuel: Double
    var lastRefuelDate: Date
}


extension FuelState {

    var estimatedFuelUsed: Double {
        distanceSinceRefuel / learnedMileage
    }

    var estimatedFuelLeft: Double {
        tankCapacityLiters - estimatedFuelUsed
    }

    var usableFuel: Double {
        max(estimatedFuelLeft * 0.85, 0)
    }

    var safeDistance: Double {
        usableFuel * learnedMileage
    }

    var maxDistance: Double {
        max(estimatedFuelLeft, 0) * learnedMileage
    }
}

