//
//  CityListViewModelTests.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//
import XCTest
@testable import UALAChallenge

@MainActor
final class CityListViewModelTests: XCTestCase {
    var sut: CityListViewModel!
    var mockRepository: MockCityRepository!

    override func setUp() {
        super.setUp()
        mockRepository = MockCityRepository()
        sut = CityListViewModel(repository: mockRepository)
    }

    override func tearDown() {
        sut = nil
        mockRepository = nil
        super.tearDown()
    }

    func test_loadCities_success() async {
        // Given
        let city1 = City.fixture(name: "Buenos Aires")
        let city2 = City.fixture(name: "Madrid")
        mockRepository.citiesToReturn = [city1, city2]

        // When
        await sut.loadCities()

        // Then
        XCTAssertFalse(sut.isLoading)
        XCTAssertNil(sut.errorMessage)
    }

    func test_toggleFavorite_callsRepository() throws {
        // Given
        let city = City.fixture()

        // When
        try sut.toggleFavorite(city)

        // Then
        XCTAssertEqual(mockRepository.toggleFavoriteCalledWith, city)
    }

    func test_searchText_filtersCities() async {
        // Given
        let city1 = City.fixture(name: "Buenos Aires")
        let city2 = City.fixture(name: "Madrid")
        mockRepository.citiesToReturn = [city1, city2]

        // When
        await sut.loadCities()
        sut.searchText = "buenos"
        sut.search()

        // Then
        XCTAssertEqual(sut.filteredCities.count, 1)
        XCTAssertEqual(sut.filteredCities.first?.name, "Buenos Aires")
    }

    func test_showOnlyFavorites_filtersCities() async {
        // Given
        let fav = City.fixture(name: "Paris", isFavorite: true)
        let notFav = City.fixture(name: "London", isFavorite: false)
        mockRepository.citiesToReturn = [fav, notFav]

        // When
        await sut.loadCities()
        sut.showOnlyFavorites = true
        sut.search()

        // Then
        XCTAssertEqual(sut.filteredCities.count, 1)
        XCTAssertEqual(sut.filteredCities.first?.name, "Paris")
    }
}
