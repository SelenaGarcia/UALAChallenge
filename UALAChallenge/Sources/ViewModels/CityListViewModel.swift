//
//  CityListViewModel.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit

@MainActor
final class CityListViewModel: ObservableObject {
    @Published var cities: [City] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText: String = ""
    @Published var showOnlyFavorites: Bool = false

    private let favoritesManager = FavoritesManager()
    private let apiService = APIService()

    func loadCities() async {
        isLoading = true
        errorMessage = nil
        do {
            let cityDTOs = try await apiService.fetchCities(
                from: "https://gist.githubusercontent.com/hernan-uala/dce8843a8edbe0b0018b32e137bc2b3a/raw/0996accf70cb0ca0e16f9a99e0ee185fafca7af1/cities.json"
            )
            let favorites = favoritesManager.getFavorites()

            self.cities = cityDTOs
                .map { dto in
                    var city = City(from: dto)
                    city.isFavorite = favorites.contains(city.id)
                    return city
                }
                .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
        } catch {
            errorMessage = "Error loading cities: \(error.localizedDescription)"
        }
        isLoading = false
    }

    func toggleFavorite(_ city: City) {
        favoritesManager.toggleFavorite(cityID: city.id)
        if let index = cities.firstIndex(where: { $0.id == city.id }) {
            cities[index].isFavorite.toggle()
        }
    }

    var filteredCities: [City] {
        cities
            .filter { city in
                (!showOnlyFavorites || city.isFavorite)
                &&
                (searchText.isEmpty || city.name.lowercased().hasPrefix(searchText.lowercased()))
            }
            .sorted {
                if $0.name == $1.name {
                    return $0.country < $1.country
                }
                return $0.name < $1.name
            }
    }
}
