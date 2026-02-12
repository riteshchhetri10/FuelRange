import SwiftUI

struct ContentView: View {

    @StateObject private var locationManager = LocationManager()

    @State private var tankCapacity: String = UserDefaults.standard.string(forKey: "tankCapacity") ?? "45"
    @State private var mileage: String = UserDefaults.standard.string(forKey: "mileage") ?? "12"
    
    @State private var showingRefuelSheet = false
    @State private var litersFilled: String = ""


    var fuelState: FuelState? {
        guard
            let tank = Double(tankCapacity),
            let kmpl = Double(mileage),
            kmpl > 0
        else {
            return nil
        }

        return FuelState(
            tankCapacityLiters: tank,
            learnedMileage: kmpl,
            distanceSinceRefuel: locationManager.totalDistance,
            lastRefuelDate: Date()
        )
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                Text("Fuel Confidence")
                    .font(.largeTitle)
                    .bold()

                VStack(alignment: .leading, spacing: 12) {

                    Text("Car Setup")
                        .font(.headline)

                    TextField("Tank Capacity (Liters)", text: $tankCapacity)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)

                    TextField("Mileage (km/L)", text: $mileage)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                .onChange(of: tankCapacity) {
                    UserDefaults.standard.set(tankCapacity, forKey: "tankCapacity")
                }
                .onChange(of: mileage) {
                    UserDefaults.standard.set(mileage, forKey: "mileage")
                }


                .background(Color(.systemGray6))
                .cornerRadius(12)

                VStack(spacing: 12) {
                    Button("Start Drive") {
                        locationManager.requestPermission()
                        locationManager.startTracking()
                    }
                    .buttonStyle(.borderedProminent)

                    Button("Stop Drive") {
                        locationManager.stopTracking()
                    }
                    .buttonStyle(.bordered)
                    
                    
                    Button("Refuel (Full Tank)") {
                        showingRefuelSheet = true
                    }
                    .buttonStyle(.bordered)
                    .tint(.orange)


                }

                Text("Distance Driven: \(String(format: "%.2f", locationManager.totalDistance)) km")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                if let state = fuelState {

                    VStack(spacing: 16) {

                        Text("Safe Distance Remaining")
                            .font(.headline)

                        Text("\(Int(state.safeDistance)) km")
                            .font(.system(size: 44, weight: .bold))
                            .foregroundColor(.green)

                        Text("Max Possible Distance")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Text("\(Int(state.maxDistance)) km")
                            .font(.title3)
                            .foregroundColor(.gray)

                        Text("Estimates are conservative and based on your average mileage.")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                    }
                    .padding()
                }
            }
            .padding()
        }
        .sheet(isPresented: $showingRefuelSheet) {
            VStack(spacing: 20) {

                Text("Enter Liters Filled")
                    .font(.headline)

                TextField("Liters", text: $litersFilled)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                Button("Confirm Refuel") {

                    if let liters = Double(litersFilled),
                       liters > 0,
                       locationManager.totalDistance > 0 {

                        let newMileage = locationManager.totalDistance / liters

                        mileage = String(format: "%.2f", newMileage)

                        locationManager.resetForRefuel()
                        litersFilled = ""
                        showingRefuelSheet = false
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Cancel") {
                    showingRefuelSheet = false
                }
            }
            .padding()
            }
    }
    

    
    
    
}

#Preview {
    ContentView()
}
