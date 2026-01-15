//
//  FavoriteView.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

struct FavoriteView: View {
    @Environment(DataManager.self) private var dataManager
    var body: some View {
        List {
            ForEach(dataManager.favoriteCars) { car in
                NavigationLink(value: car) {
                    Text(car.brand + "-" + car.model)
                }
            }
        }.navigationTitle(Text("Favorieten"))
            .navigationDestination(for: Car.self) {
                car in CarDetailView(car:car)
            }
        
        
    }
    }

#Preview {
    FavoriteView()
}
