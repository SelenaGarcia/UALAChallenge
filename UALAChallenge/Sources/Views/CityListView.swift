//
//  CityListView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import SwiftUI
import MapKit

struct CityListView: View {
    @StateObject private var viewModel = CityListViewModel()
    @State private var selectedCityForMap: City?
    @State private var selectedCityForDetail: City?

    var body: some View {
        GeometryReader { geometry in
            if geometry.size.width > 600 {
                HStack(spacing: 0) {
                    VStack {
                        TextField("Search cities...", text: $viewModel.searchText)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal)

                        Toggle("Show only favorites", isOn: $viewModel.showOnlyFavorites)
                            .padding(.horizontal)

                        List(viewModel.filteredCities) { city in
                            cityRow(city)
                        }
                        .listStyle(.plain)
                    }
                    .frame(width: geometry.size.width * 0.3)

                    if let city = selectedCityForMap {
                        CityMapView(city: city)
                            .frame(width: geometry.size.width * 0.7)
                    } else {
                        Text("Select a city")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(Color.gray.opacity(0.1))
                    }
                }
                .navigationDestination(item: $selectedCityForDetail) { city in
                    CityDetailView(city: city)
                }
            } else {
                NavigationStack {
                    VStack {
                        TextField("Search cities...", text: $viewModel.searchText)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding(.horizontal)

                        Toggle("Show only favorites", isOn: $viewModel.showOnlyFavorites)
                            .padding(.horizontal)

                        List(viewModel.filteredCities) { city in
                            cityRow(city)
                        }
                        .listStyle(.plain)
                        .navigationTitle("Cities")
                        .navigationDestination(item: $selectedCityForMap) { city in
                            CityFullMapView(city: city)
                        }
                        .navigationDestination(item: $selectedCityForDetail) { city in
                            CityDetailView(city: city)
                        }
                    }
                }
            }
        }
    }

    private func cityRow(_ city: City) -> some View {
        HStack {
            VStack(alignment: .leading) {
                Text("\(city.name), \(city.country)")
                    .font(.headline)
                Text("Lat: \(city.coordinate.latitude), Lon: \(city.coordinate.longitude)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .contentShape(Rectangle())

            Spacer()

            Button {
                viewModel.toggleFavorite(city)
            } label: {
                Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(city.isFavorite ? .red : .gray)
            }
            .buttonStyle(BorderlessButtonStyle())

            Button {
                selectedCityForDetail = city
            } label: {
                Image(systemName: "info.circle")
                    .foregroundColor(.blue)
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .contentShape(Rectangle())
        .onTapGesture {
            selectedCityForMap = city
        }
    }
}
