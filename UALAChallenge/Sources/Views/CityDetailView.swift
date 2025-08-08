//
//  CityDetailView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit

struct CityDetailView: View {
    let city: City
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(city.name)
                .font(.largeTitle)
                .bold()
            Text("Country: \(city.country)")
                .font(.title3)
            Text("Latitude: \(city.coordinate.latitude), Longitude: \(city.coordinate.longitude)")
            CityMapView(city: city)
                .navigationTitle(city.name)
                .navigationBarTitleDisplayMode(.inline)
            Spacer()
        }
        .padding()
    }
}
