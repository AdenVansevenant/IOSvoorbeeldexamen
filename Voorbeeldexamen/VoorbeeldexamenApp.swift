//
//  VoorbeeldexamenApp.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

@main
struct VoorbeeldexamenApp: App {
    let dataManager = DataManager()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .task {
                await dataManager.loadCars()
            }
                .environment(dataManager)
        }
    }
}
