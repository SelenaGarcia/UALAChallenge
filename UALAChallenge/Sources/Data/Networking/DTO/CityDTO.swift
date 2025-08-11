//
//  CityDTO.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 10/08/2025.
//

import Foundation

struct CityDTO: Codable {
    let country: String
    let name: String
    let id: Int
    let coord: CoordinatesDTO

    enum CodingKeys: String, CodingKey {
        case country
        case name
        case id = "_id"
        case coord
    }

    struct CoordinatesDTO: Codable {
        let lon: Double
        let lat: Double
    }
}
