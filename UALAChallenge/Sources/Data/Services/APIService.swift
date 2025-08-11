//
//  APIService.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//

import Foundation

final class APIService {
    func fetchCities(from urlString: String) async throws -> [CityDTO] {
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        return try decoder.decode([CityDTO].self, from: data)
    }
}
