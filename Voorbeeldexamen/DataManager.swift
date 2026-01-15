import Foundation

enum SortPreference: String, CaseIterable {
    case price = "Prijs"
    case brand = "Merk"
    case year = "Jaar"
}

@Observable
class DataManager {
    var cars: [Car] = []
    var favorites: Set<Int> = []
    var SortPreference: SortPreference = .price
    var selectedFilter: String = "Alle"

    func loadCars() async {
        let response: CarsResponse = load("cars.json")
        cars = response.cars

        do {
            print("⏳ Loading car data...")
            try await Task.sleep(for: .seconds(1))
            print("✅ Data loaded successfully.")
        } catch {
            print("❌ Failed to load cars:", error)
        }
    }

    func isFavorite(_ carId: Int) -> Bool {
        favorites.contains(carId)
    }

    func toggleFavorite(_ carId: Int) {
        if favorites.contains(carId) {
            favorites.remove(carId)
        } else {
            favorites.insert(carId)
        }
    }

    var favoriteCars: [Car] {
        cars.filter { favorites.contains($0.id) }
    }

    func filteredCars() -> [Car] {
        let filtered = selectedFilter == "Alle"
            ? cars
            : cars.filter { $0.fuelType == selectedFilter }

        return filtered.sorted { car1, car2 in
            switch SortPreference {
            case .price:
                return car1.price < car2.price
            case .brand:
                return car1.brand < car2.brand
            case .year:
                return car1.year > car2.year
            }
        }
    }
}

func load<T: Decodable>(_ filename: String) -> T {
    let data: Data

    guard let file = Bundle.main.url(forResource: filename, withExtension: nil) else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }

    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }

    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
