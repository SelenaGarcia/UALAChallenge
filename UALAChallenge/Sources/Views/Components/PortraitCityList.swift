//
//  PortraitCityList.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 09/08/2025.
//
import SwiftUI

struct PortraitCityList: View {
    let cities: [City]
    @ObservedObject var viewModel: CityListViewModel
    @Binding var selectedCityForMap: City?
    @Binding var selectedCityForDetail: City?

    var body: some View {
        NavigationStack {
            VStack {
                SearchBarView(searchText: $viewModel.searchText)
                FavoritesToggleView(showOnlyFavorites: $viewModel.showOnlyFavorites)
                CityListViewComponent(
                    cities: viewModel.filterCities(cities),
                    toggleFavorite: viewModel.toggleFavorite(for:),
                    onSelectMap: { selectedCityForMap = $0 },
                    onSelectDetail: { selectedCityForDetail = $0 }
                )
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
