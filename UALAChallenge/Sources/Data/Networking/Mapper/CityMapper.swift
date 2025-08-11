//
//  CityMapper.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//

extension City {
    init(from dto: CityDTO) {
        self.id = dto.id
        self.name = dto.name
        self.country = dto.country
        self.latitude = dto.coord.lat
        self.longitude = dto.coord.lon
        self.isFavorite = false
    }
}
