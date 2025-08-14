//
//  CityDetail.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//

import Foundation

struct CityDetail: Codable {
    let population: Int?
    let cca2: String?
    let capital: [String]?
    let flag: String?
    let timezones: [String]?
    let name: Name?
    let flags: Flags?

    struct Name: Codable {
        let common: String?
        let official: String?
    }

    struct Flags: Codable {
        let png: String?
        let svg: String?
        let alt: String?
    }

    init(population: Int?, cca2: String?, capital: [String]?, flag: String?, timezones: [String]?, name: Name?, flags: Flags?) {
        self.population = population
        self.cca2 = cca2
        self.capital = capital
        self.flag = flag
        self.timezones = timezones
        self.name = name
        self.flags = flags
    }
}
