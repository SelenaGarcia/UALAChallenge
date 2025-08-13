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
                    cities: cities,
                    toggleFavorite: viewModel.toggleFavorite,
                    onSelectMap: { selectedCityForMap = $0 },
                    onSelectDetail: { selectedCityForDetail = $0 },
                    onRefresh: {
                        await viewModel.loadCities(stratgy: .remoteOnly)
                    }
                )
                .navigationTitle("Cities (\(cities.count))")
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
