//
//  CityMapView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit

struct CityMapView: View {
    let city: City
    @State private var region: MKCoordinateRegion

    init(city: City) {
        self.city = city
        _region = State(initialValue: MKCoordinateRegion(
            center: city.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
        ))
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [city]) { city in
            MapMarker(coordinate: city.coordinate, tint: .red)
        }
        .ignoresSafeArea()
    }
}

struct CityFullMapView: View {
    let city: City
    var body: some View {
        CityMapView(city: city)
            .navigationTitle(city.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}
