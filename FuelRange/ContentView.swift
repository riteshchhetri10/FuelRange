import SwiftUI

struct ContentView: View {
    
    @State private var tankCapacity: String = "45"
    @State private var mileage: String = "12"
    @State private var distance: String = "300"
    
    var fuelState: FuelState? {
        guard
            let tank = Double(tankCapacity),
            let kmpl = Double(mileage),
            let dist = Double(distance),
            kmpl > 0
        else {
            return nil
        }
        
        return FuelState(
            tankCapacityLiters: tank,
            learnedMileage: kmpl,
            distanceSinceRefuel: dist,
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
                    
                    TextField("Distance Since Refuel (km)", text: $distance)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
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
                } else {
                    
                    Text("Please enter valid numeric values.")
                        .foregroundColor(.red)
                        .padding()
                }
            }
            .padding()
        }
    }
}


#Preview {
    ContentView()
}
