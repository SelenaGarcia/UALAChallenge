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
                Text("Cities 📍")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top)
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
                .scrollContentBackground(.hidden)
                .background(Color.green.opacity(0.6))
                .listStyle(.plain)
                .tint(.white)
                .navigationTitle("")
                .navigationDestination(item: $selectedCityForMap) { city in
                    CityFullMapView(city: city)
                }
                .navigationDestination(item: $selectedCityForDetail) { city in
                    CityDetailView(city: city)
                }
            }
            .background(Color.purple.opacity(0.6))
            .toolbarBackground(Color.green.opacity(0.6), for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
        }
    }
}
