//
//  SettingView.swift
//  Voorbeeldexamen
//
//  Created by Aden Vansevenant       on 14/01/2026.
//

import SwiftUI

struct SettingView: View {
    @Environment(DataManager.self) private var dataManager
    var body: some View {
        @Bindable var datamanager = dataManager
        NavigationStack {
            List {
                Picker("Sorteer voorkeur", selection: $datamanager.SortPreference) {
                    ForEach(SortPreference.allCases, id: \.self) { preference in
                            Text(preference.rawValue).tag(preference)
                        }
                        
                    }
                }
            }
        }
    }

#Preview {
    SettingView()
}
