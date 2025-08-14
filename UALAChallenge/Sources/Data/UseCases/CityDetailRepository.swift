//
//  CityDetailRepository.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//

protocol CityDetailRepositoryProtocol {
    func fetchExtraInfo(for city: City) async throws -> CityDetail?
}

struct CityDetailRepository: CityDetailRepositoryProtocol {
    private let apiService: APIService

    init(apiService: APIService = APIService()) {
        self.apiService = apiService
    }

    func fetchExtraInfo(for city: City) async throws -> CityDetail? {
        let url = "https://restcountries.com/v3.1/alpha/\(city.country)"
        return try await apiService.fetchCityExtraInfo(from: url)
    }
}
