import SwiftUI

struct HomeView: View {
    @Environment(DataManager.self) private var dataManager

    var body: some View {
        NavigationStack {
            ScrollView {
                Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 8) {
                    ForEach(dataManager.filteredCars()) { car in
                        NavigationLink {
                            CarDetailView(car: car)
                        } label: {
                            GridRow {
                                Text(car.brand)
                                Text(car.model)
                                Text(car.color)
                                Text(car.fuelType)
                                Text("prijs: \(car.price)")
                                Text("Year: \(car.year)")
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            
        }
    }
}
