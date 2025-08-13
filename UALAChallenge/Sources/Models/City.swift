//
//  City.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import MapKit
import SwiftData

@Model
final class City: Identifiable, Hashable {
    @Attribute(.unique) var id: Int
    var name: String
    var country: String
    var latitude: Double
    var longitude: Double
    @Attribute var nameLowerCased: String
    var isFavorite: Bool

    init(id: Int, name: String, country: String, latitude: Double, longitude: Double, isFavorite: Bool) {
        self.id = id
        self.name = name
        self.country = country
        self.latitude = latitude
        self.longitude = longitude
        self.nameLowerCased = name.lowercased()
        self.isFavorite = isFavorite
    }

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
