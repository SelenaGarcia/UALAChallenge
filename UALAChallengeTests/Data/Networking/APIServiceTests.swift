//
//  APIServiceTests.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//
import XCTest
@testable import UALAChallenge

final class APIServiceTests: XCTestCase {

    func test_fetchCities_success() async throws {
        let json = Data("""
        [
            {"_id": 1, "country": "US", "name": "Denver", "coord": {"lon": -104.9903, "lat": 39.7392}}
        ]
        """.utf8)

        let mockSession = MockNetworkSession(dataToReturn: json)

        mockSession.dataToReturn = json
        let service = APIService(session: mockSession)

        let cities = try await service.fetchCities(from: "test")

        XCTAssertEqual(cities.count, 1)
        XCTAssertEqual(cities.first?.name, "Denver")
        XCTAssertEqual(cities.first?.country, "US")
    }

    func test_fetchCities_invalidJSON_throwsDecodingError() async {
        let mockSession = MockNetworkSession(dataToReturn: Data("invalid json".utf8))
        let service = APIService(session: mockSession)

        do {
            _ = try await service.fetchCities(from: "https://google.com")
            XCTFail("Expected to throw but did not")
        } catch {
            if error is DecodingError {
            } else {
                XCTFail("Unexpected error type: \(error)")
            }
        }
    }

    func test_fetchCities_badURL_throwsURLError() async {
        let service = APIService()

        do {
            _ = try await service.fetchCities(from: "")
            XCTFail("Expected to throw but did not")
        } catch {
            if let urlError = error as? URLError {
                XCTAssertEqual(urlError.code, .badURL)
            } else {
                XCTFail("Unexpected error type: \(error)")
            }
        }
    }
}
