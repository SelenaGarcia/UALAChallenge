//
//  CityListViewModel.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit

final class CityListViewModel: ObservableObject {
    @Published var cities: [City] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText: String = ""
    @Published var showOnlyFavorites: Bool = false

    private let apiService = APIService()

    func loadCities() async {
        isLoading = true
        errorMessage = nil
        do {
            let cityDTOs = try await apiService.fetchCities(
                from: "https://gist.githubusercontent.com/hernan-uala/dce8843a8edbe0b0018b32e137bc2b3a/raw/0996accf70cb0ca0e16f9a99e0ee185fafca7af1/cities.json"
            )
            self.cities = cityDTOs.map { City(from: $0) }
        } catch {
            errorMessage = "Error loading cities: \(error.localizedDescription)"
        }
        isLoading = false
    }

    func toggleFavorite(_ city: City) {
        if let index = cities.firstIndex(of: city) {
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
