//
//  CityMapper.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 11/08/2025.
//

extension City {
    convenience init(from dto: CityDTO) {
        self.init(id: dto.id,
                  name: dto.name,
                  country: dto.country,
                  latitude: dto.coord.lat,
                  longitude: dto.coord.lon,
                  isFavorite: false,
        )
    }
}
