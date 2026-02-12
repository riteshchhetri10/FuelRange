//
//  LocationManager.swift
//  FuelRange
//
//  Created by Ritesh Chhetri on 12/02/26.
//
import Foundation
import CoreLocation
import Combine

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {

    private let distanceKey = "savedTotalDistance"
    private let manager = CLLocationManager()

    @Published var totalDistance: Double = UserDefaults.standard.double(forKey: "savedTotalDistance") {
        didSet {
            UserDefaults.standard.set(totalDistance, forKey: distanceKey)
        }
    }

    private var lastLocation: CLLocation?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func startTracking() {
        lastLocation = nil
        manager.startUpdatingLocation()
    }

    func stopTracking() {
        manager.stopUpdatingLocation()
    }
    
    func resetForRefuel() {
        totalDistance = 0
    }


    func locationManager(_ manager: CLLocationManager,
                         didUpdateLocations locations: [CLLocation]) {

        guard let newLocation = locations.last else { return }

        if let lastLocation = lastLocation {
            let distance = newLocation.distance(from: lastLocation)
            totalDistance += distance / 1000.0
        }

        self.lastLocation = newLocation
    }
}

