//
//  CityListViewModel.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit

final class CityListViewModel: ObservableObject {
    @Published var cities: [City] = [
        City(name: "Buenos Aires", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -34.6037, longitude: -58.3816)),
        City(name: "Córdoba", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -31.4201, longitude: -64.1888)),
        City(name: "Rosario", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -32.9442, longitude: -60.6505)),
        City(name: "Buenos Aires", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -34.6037, longitude: -58.3816)),
        City(name: "Córdoba", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -31.4201, longitude: -64.1888)),
        City(name: "Rosario", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -32.9442, longitude: -60.6505)),
        City(name: "Buenos Aires", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -34.6037, longitude: -58.3816)),
        City(name: "Córdoba", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -31.4201, longitude: -64.1888)),
        City(name: "Rosario", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -32.9442, longitude: -60.6505)),
        City(name: "Buenos Aires", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -34.6037, longitude: -58.3816)),
        City(name: "Córdoba", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -31.4201, longitude: -64.1888)),
        City(name: "Rosario", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -32.9442, longitude: -60.6505)),
        City(name: "Buenos Aires", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -34.6037, longitude: -58.3816)),
        City(name: "Córdoba", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -31.4201, longitude: -64.1888)),
        City(name: "Rosario", country: "AR",
             coordinate: CLLocationCoordinate2D(latitude: -32.9442, longitude: -60.6505))
    ]
    func toggleFavorite(_ city: City) {
        if let index = cities.firstIndex(of: city) {
            cities[index].isFavorite.toggle()
        }
    }
}
