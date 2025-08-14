//
//  FavoritesManager.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//
import Foundation

final class FavoritesManager {
    private let key = "favoriteCities"
    private let defaults = UserDefaults.standard

    func getFavorites() -> Set<Int> {
        let ids = defaults.array(forKey: key) as? [Int] ?? []
        return Set(ids)
    }

    func toggleFavorite(cityID: Int) {
        var favorites = getFavorites()
        if favorites.contains(cityID) {
            favorites.remove(cityID)
        } else {
            favorites.insert(cityID)
        }
        defaults.set(Array(favorites), forKey: key)
    }

    func isFavorite(cityID: Int) -> Bool {
        getFavorites().contains(cityID)
    }
}
