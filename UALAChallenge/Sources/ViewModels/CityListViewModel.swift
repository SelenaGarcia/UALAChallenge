//
//  CityListViewModel.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import SwiftUI
import MapKit
import SwiftData

@MainActor
final class CityListViewModel: ObservableObject {

    // MARK: - Dependencies
    private let context: ModelContext
    private let apiService: APIService
    private let favoritesManager: FavoritesManager

    // MARK: - Constants
    private let citiesURL = "https://gist.githubusercontent.com/hernan-uala/dce8843a8edbe0b0018b32e137bc2b3a/raw/0996accf70cb0ca0e16f9a99e0ee185fafca7af1/cities.json"

    // MARK: - Published Properties
    @Published private(set) var filteredCities: [City] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var searchText = "" {
        didSet { scheduleSearch() }
    }
    @Published var showOnlyFavorites = false {
        didSet { scheduleSearch() }
    }

    // MARK: - Private State
    private var cities: [City] = []
    private var preSearchedMaps: [String: [City]] = [:]
    private var searchTask: Task<Void, Never>?

    // MARK: - Init
    init(
        context: ModelContext,
        apiService: APIService = APIService(),
        favoritesManager: FavoritesManager = FavoritesManager()
    ) {
        self.context = context
        self.apiService = apiService
        self.favoritesManager = favoritesManager
    }

    // MARK: - Public Methods
    func loadCities() async {
        isLoading = true
        errorMessage = nil
        do {
            let localCities = try context.fetch(FetchDescriptor<City>(sortBy: [SortDescriptor(\.nameLowerCased)]))

            if localCities.isEmpty {
                let remoteCities = try await apiService.fetchCities(from: citiesURL)
                let mappedCities = remoteCities.map { City(from: $0) }

                mappedCities.forEach(context.insert)
                try context.save()

                preparePreSearchData(for: mappedCities)
                cities = mappedCities
                filteredCities = mappedCities
            } else {
                preparePreSearchData(for: localCities)
                cities = localCities
                filteredCities = localCities
            }
        } catch {
            errorMessage = "Error loading cities: \(error.localizedDescription)"
        }

        isLoading = false
    }

    func toggleFavorite(_ city: City) {
        city.isFavorite.toggle()
        do {
            try context.save()
        } catch {
            errorMessage = "Error saving favorite: \(error.localizedDescription)"
        }
    }

    func search() {
        if showOnlyFavorites {
            searchFavorites()
        } else if searchText.isEmpty {
            filteredCities = cities
        } else {
            filteredCities = preSearchedMaps[searchText] ?? []
        }
    }

    // MARK: - Private Helpers
    private func scheduleSearch() {
        searchTask?.cancel()
        searchTask = Task(priority: .background) { self.search() }
    }

    private func preparePreSearchData(for cities: [City]) {
        preSearchedMaps.removeAll()

        for city in cities {
            for index in 1..<city.name.count {
                let prefix = String(city.name.prefix(index))
                preSearchedMaps[prefix, default: []].append(city)
            }
        }
    }

    private func searchFavorites() {
        guard !searchText.isEmpty else {
            filteredCities = showOnlyFavorites
            ? cities.filter { $0.isFavorite }
            : cities
            return
        }

        let prefixLower = searchText.lowercased()
        let predicate = #Predicate<City> { city in
            city.nameLowerCased.starts(with: prefixLower) && city.isFavorite
        }

        let descriptor = FetchDescriptor<City>(
            predicate: predicate,
            sortBy: [SortDescriptor(\.nameLowerCased)]
        )

        do {
            filteredCities = try context.fetch(descriptor)
        } catch {
            errorMessage = "Failed to search favorites: \(error.localizedDescription)"
        }
    }
}
