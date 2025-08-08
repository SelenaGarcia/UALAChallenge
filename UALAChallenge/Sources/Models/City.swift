//
//  City.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import SwiftUI
import MapKit

struct City: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let country: String
    let coordinate: CLLocationCoordinate2D
    var isFavorite: Bool = false
}
