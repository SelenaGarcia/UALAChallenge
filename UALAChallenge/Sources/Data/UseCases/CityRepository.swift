//
//  CityRepository.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 12/08/2025.
//

import SwiftData
import SwiftUI

protocol CityRepositoryProtocol {
    func loadCities(strategy: LoadStrategy) async throws -> [City]
    func toggleFavorite(city: City) throws
}

enum LoadStrategy {
    case localFirst
    case remoteOnly
}

final class CityRepository: CityRepositoryProtocol {
    private let context: ModelContext
    private let apiCities: APIService
    private let citiesURL = "https://gist.githubusercontent.com/hernan-uala/dce8843a8edbe0b0018b32e137bc2b3a/raw/0996accf70cb0ca0e16f9a99e0ee185fafca7af1/cities.json"

    init(context: ModelContext, apiCities: APIService = APIService()) {
        self.context = context
        self.apiCities = apiCities
    }

    func loadCities(strategy: LoadStrategy) async throws -> [City] {
        switch strategy {
        case .localFirst:
            let local = try context.fetch(
                FetchDescriptor<City>(sortBy: [SortDescriptor(\.nameLowerCased)])
            )
            if !local.isEmpty { return local }
            fallthrough
        case .remoteOnly:
            let dtos = try await apiCities.fetchCities(from: citiesURL)
            let mapped = dtos.map { City(from: $0) }
            mapped.forEach(context.insert)
            try context.save()
            return mapped
        }
    }

    func toggleFavorite(city: City) throws {
        city.isFavorite = !city.isFavorite
        try context.save()
    }
}
