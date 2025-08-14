//
//  APIService.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//

import Foundation

final class APIService {
    private let session: NetworkSession

    init(session: NetworkSession = NetworkSession()) {
        self.session = session
    }

    func fetchCities(from urlString: String) async throws -> [CityDTO] {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let data = try await session.data(from: url)
        let decoder = JSONDecoder()
        return try decoder.decode([CityDTO].self, from: data)
    }

    func fetchCityExtraInfo(from urlString: String) async throws -> CityDetail? {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let data = try await session.data(from: url)
        let decoder = JSONDecoder()
        return try decoder.decode([CityDetail].self, from: data).first
    }
}
