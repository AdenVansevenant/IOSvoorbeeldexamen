//
//  CarDetailView.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

struct CarDetailView: View {
    @Environment(DataManager.self) private var dataManager
    let car: Car
    @State var isFavorite = false
    @State var selectedFilter = "Alle"
    var body: some View {
        ScrollView {
            VStack {
                Text("\(car.brand) \(car.model)")
                Divider()
                
                Text("id:  + \(car.id)")
                
                Text("brand:  \(car.brand)")
                Text("model:  \(car.model)")
                Text("year:  \(car.year)")
                Text("price:  \(car.price)")
                Text("color:  \(car.color)")
                Text("fueltype:  \(car.fuelType)")
                Text("imageurl:  \(car.imageURL)")
                
            }
            Button {
                isFavorite.toggle()
                dataManager.toggleFavorite(car.id)
            } label: {
                HStack {
                    Text(isFavorite ? "Favoriet": "Markeer als favoriet")
                }
            }
        }.navigationTitle("Details auto")
        
    }
}

#Preview {
    CarDetailView(car: Car(
        id: 1,
        brand: "BMW",
        model: "M3",
        year: 2023,
        price: 75000,
        color: "blauw",
        fuelType: "Benzine",
        imageURL: "bmw-m3"
    ))
    .environment(DataManager())
}
