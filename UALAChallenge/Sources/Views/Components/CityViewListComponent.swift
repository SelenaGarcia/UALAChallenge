//
//  CityViewListComponent.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 09/08/2025.
//
import SwiftUI

struct CityListViewComponent: View {
    let cities: [City]
    let toggleFavorite: (City) -> Void
    let onSelectMap: (City) -> Void
    let onSelectDetail: (City) -> Void

    var body: some View {
        List(cities) { city in
            HStack {
                VStack(alignment: .leading) {
                    Text("\(city.name), \(city.country)")
                        .font(.headline)
                    Text("Lat: \(city.latitude), Lon: \(city.longitude)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Button {
                    toggleFavorite(city)
                } label: {
                    Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(city.isFavorite ? .red : .gray)
                }
                .buttonStyle(BorderlessButtonStyle())
                Button {
                    onSelectDetail(city)
                } label: {
                    Image(systemName: "info.circle")
                        .foregroundColor(.blue)
                }
                .buttonStyle(BorderlessButtonStyle())
            }
            .contentShape(Rectangle())
            .onTapGesture {
                onSelectMap(city)
            }
        }
        .listStyle(.plain)
    }
}
