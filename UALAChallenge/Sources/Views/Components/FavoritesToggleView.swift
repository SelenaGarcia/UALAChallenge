//
//  FavoritesToggleView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 09/08/2025.
//
import SwiftUI

struct FavoritesToggleView: View {
    @Binding var showOnlyFavorites: Bool

    var body: some View {
        Toggle("Show only favorites", isOn: $showOnlyFavorites)
            .padding(.horizontal)
    }
}
