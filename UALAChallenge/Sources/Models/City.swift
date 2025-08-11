//
//  City.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import MapKit

struct City: Identifiable, Hashable {
    let id: Int
    let name: String
    let country: String
    let latitude: Double
    let longitude: Double
    var isFavorite: Bool = false

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

