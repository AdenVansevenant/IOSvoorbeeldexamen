//
//  FilterView.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

struct FilterView: View {
    @Binding var selectedFilter: String
    var body: some View {
        VStack{
            Text("Filter auto's")
            Picker("Brandstof", selection: $selectedFilter){
                Text("Alle").tag("Alle")
                Text("Elektrisch").tag("Elektrisch")
                Text("Benzine").tag("Benzine")
            }
            Spacer()
        }
    }
}
