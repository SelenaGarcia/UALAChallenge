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

    private let repository: CityRepositoryProtocol

    // MARK: - Published Properties
    @Published private(set) var filteredCities: [City] = []
    @Published var isLoading = true
    @Published var errorMessage: String?
    @Published var searchText = "" {
        didSet { scheduleSearch() }
    }
    @Published var showOnlyFavorites = false {
        didSet { scheduleSearch() }
    }

    // MARK: - Private State
    private var allCities: [City] = []
    private var prefixIndex: [String: [City]] = [:]
    private var searchTask: Task<Void, Never>?

    // MARK: - Init
    init(repository: CityRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - Public Methods
    func loadCities(stratgy: LoadStrategy = .localFirst) async {
        isLoading = true
        errorMessage = nil
        do {
            let cities = try await repository.loadCities(strategy: stratgy)
            allCities = cities
            buildPrefixIndex(for: cities)
            applyFilters()
        } catch {
            errorMessage = "Error loading cities: \(error.localizedDescription)"
        }

        isLoading = false
    }

    func toggleFavorite(_ city: City) {
        do {
            try repository.toggleFavorite(city: city)
            applyFilters()
        } catch {
            errorMessage = "Error saving favorite: \(error.localizedDescription)"
        }
    }

    func search() {
        applyFilters()
    }

    // MARK: - Private Helpers
    private func scheduleSearch() {
        searchTask?.cancel()
        searchTask = Task(priority: .background) { self.search() }
    }

    private func applyFilters() {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let base: [City]

        if query.isEmpty {
            base = allCities
        } else if let fast = prefixIndex[query] {
            base = fast
        } else {
            base = allCities.filter { $0.nameLowerCased.hasPrefix(query) }
        }

        filteredCities = showOnlyFavorites ? base.filter { $0.isFavorite } : base
    }

    private func buildPrefixIndex(for cities: [City]) {
        prefixIndex.removeAll(keepingCapacity: true)
        for city in cities {
            let lower = city.nameLowerCased
            guard !lower.isEmpty else { continue }
            for index in 1...lower.count {
                let key = String(lower.prefix(index))
                prefixIndex[key, default: []].append(city)
            }
        }
    }
}
