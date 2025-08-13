//
//  ContentView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var context

    var body: some View {
        CityListView(modelContext: context)
    }
}

#Preview {
    @Previewable @Environment(\.modelContext) var context
    CityListView(modelContext: context)
}
