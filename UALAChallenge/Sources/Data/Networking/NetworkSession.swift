//
//  NetworkSession.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//

import Foundation

protocol NetworkSessionProtocol {
    func data(from url: URL) async throws -> Data
}

class NetworkSession: NetworkSessionProtocol {
    func data(from url: URL) async throws -> Data {
        let response = try await URLSession.shared.data(from: url)
        return response.0
    }
}
