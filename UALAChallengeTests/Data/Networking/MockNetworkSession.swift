//
//  MockNetworkSession.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//
import Foundation
@testable import UALAChallenge

final class MockNetworkSession: NetworkSession {
    var dataToReturn: Data
    var errorToThrow: Error?

    init(dataToReturn: Data, errorToThrow: Error? = nil) {
        self.dataToReturn = dataToReturn
        self.errorToThrow = errorToThrow
    }

    override func data(from url: URL) async throws -> Data {
        if let error = errorToThrow {
            throw error
        }

        return dataToReturn
    }
}
