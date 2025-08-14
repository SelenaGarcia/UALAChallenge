//
//  CityDetailViewModelTests.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//

import XCTest
@testable import UALAChallenge

@MainActor
final class CityDetailViewModelTests: XCTestCase {
    var sut: CityDetailViewModel!
    var mockCityDetailRepository: MockCityDetailRepository!
    var city: City!

    override func setUp() {
        super.setUp()
        mockCityDetailRepository = MockCityDetailRepository()
        city = City.fixture(name: "Test City")
        sut = CityDetailViewModel(
            city: city,
            repository: mockCityDetailRepository)
    }

    override func tearDown() {
        sut = nil
        mockCityDetailRepository = nil
        city = nil
        super.tearDown()
    }

    func test_loadExtraInfo_success() async {
        // Given
        mockCityDetailRepository.extraInfoToReturn = CityDetail(
            population: 500000,
            cca2: "AR",
            capital: ["capitalX"],
            flag: "🏙",
            timezones: ["UTC-03:00"],
            name: CityDetail.Name(
                common: "Test City",
                official: "The Official Test City"),
            flags: CityDetail.Flags(
                png: "https://example.com/flag.png",
                svg: "https://example.com/flag.svg",
                alt: "Flag of Testland"
            )
        )

        // When
        await sut.loadExtraInfo()

        // Then
        XCTAssertNotNil(sut.extraDetailInfo)
        XCTAssertEqual(sut.extraDetailInfo?.population, 500000)
        XCTAssertNil(sut.errorMessage)
    }

    func test_loadExtraInfo_failure_setsErrorMessage() async {
        // Given
        mockCityDetailRepository.shouldThrowError = true

        // When
        await sut.loadExtraInfo()

        // Then
        XCTAssertNotNil(sut.errorMessage)
        XCTAssertNil(sut.extraDetailInfo)
    }
}
