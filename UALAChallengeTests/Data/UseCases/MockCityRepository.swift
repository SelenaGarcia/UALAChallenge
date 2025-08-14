//
//  MockCityRepository.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//

import Foundation
@testable import UALAChallenge

final class MockCityRepository: CityRepositoryProtocol {
    var citiesToReturn: [City] = []
    var shouldThrowError = false
    var toggleFavoriteCalledWith: City?

    func loadCities(strategy: UALAChallenge.LoadStrategy) async throws -> [City] {
        if shouldThrowError { throw URLError(.badServerResponse) }
        return citiesToReturn
    }

    func toggleFavorite(city: City) throws {
        toggleFavoriteCalledWith = city
    }
}

extension City {
    static func fixture(
        name: String = "Test City",
        isFavorite: Bool = false,
        country: String = "Test Country",
    ) -> City {
        City(
            id: 12345,
            name: name,
            country: country,
            latitude: 13.00,
            longitude: 63.00,
            isFavorite: isFavorite
        )
    }
}
