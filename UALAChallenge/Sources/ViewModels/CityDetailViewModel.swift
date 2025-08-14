//
//  CityDetailViewModel.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//
import SwiftUI

@MainActor
final class CityDetailViewModel: ObservableObject {
    @Published var city: City
    @Published var extraDetailInfo: CityDetail?
    @Published var isLoading = false
    @Published var isDayTime = false
    @Published var errorMessage: String?

    private let repository: CityDetailRepositoryProtocol

    init(city: City, repository: CityDetailRepositoryProtocol) {
        self.city = city
        self.repository = repository
    }

    func loadExtraInfo() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            extraDetailInfo = try await repository.fetchExtraInfo(for: city)
        } catch {
            errorMessage = "Error loading extra info: \(error.localizedDescription)"
        }

        isDayTime = Date.isDaytime(in: extraDetailInfo?.timezones?.first)
    }
}
