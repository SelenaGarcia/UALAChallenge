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
    let onRefresh: () async -> Void

    var body: some View {
        List(cities) { city in
            CityListRowViewComponent(
                city: city,
                toggleFavorite: toggleFavorite,
                onSelectMap: onSelectMap,
                onSelectDetail: onSelectDetail
            )
        }
        .id(UUID())
        .refreshable(action: {
            print("Refreshing!")
            await onRefresh()
        })
        .listStyle(.plain)
    }
}

struct CityListRowViewComponent: View {
    let city: City
    let toggleFavorite: (City) -> Void
    let onSelectMap: (City) -> Void
    let onSelectDetail: (City) -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("\(city.name), \(city.country)")
                    .font(.headline)
                Text("Lat: \(city.coordinate.latitude), Lon: \(city.coordinate.longitude)")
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

}
