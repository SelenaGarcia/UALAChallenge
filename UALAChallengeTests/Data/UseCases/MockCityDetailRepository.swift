//
//  MockCityDetailRepository.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//

import Foundation
@testable import UALAChallenge

// MARK: - Mock API Service
final class MockCityDetailRepository: CityDetailRepositoryProtocol {
    func fetchExtraInfo(for city: UALAChallenge.City) async throws -> UALAChallenge.CityDetail? {
        if shouldThrowError {
            throw URLError(.badServerResponse)
        }
        return extraInfoToReturn ?? CityDetail.fixture()
    }

    var extraInfoToReturn: CityDetail?
    var shouldThrowError = false
}

// MARK: - Fixture City
extension CityDetail {
    static func fixture(
        population: Int? = 500000,
        cca2: String? = "TC",
        capital: [String]? = ["Testville"],
        flag: String? = "🏙",
        timezones: [String]? = ["UTC+03:30"],
        name: Name? = Name(common: "Test City", official: "The Official Test City"),
        flags: Flags? = Flags(
            png: "https://example.com/flag.png",
            svg: "https://example.com/flag.svg",
            alt: "Flag of Testland"
        )
    ) -> CityDetail {
        CityDetail(
            population: population,
            cca2: cca2,
            capital: capital,
            flag: flag,
            timezones: timezones,
            name: name,
            flags: flags
        )
    }
}
