//
//  ContentView.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView
        {
            Tab("Home", image: "Home") {
                HomeView()
            }
            Tab("Favorites", image: "heart") {
                FavoriteView()
            }
            Tab("Settings", image: "gear") {
                SettingView()
            }
            
        }
    }
}

#Preview {
    ContentView()
}
