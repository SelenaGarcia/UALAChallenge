//
//  LandscapeCityList.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 09/08/2025.
//
import SwiftUI

struct LandscapeCityList: View {
    let cities: [City]
    @ObservedObject var viewModel: CityListViewModel
    @Binding var selectedCityForMap: City?
    @Binding var selectedCityForDetail: City?
    let width: CGFloat

    var body: some View {
        NavigationStack {
            HStack(spacing: 0) {
                VStack {
                    Text("Cities 📍")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, UIDevice.current.orientation.isLandscape ? 30 : 0)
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
                }
                .scrollContentBackground(.hidden)
                .background(Color.green.opacity(0.6))
                .listStyle(.plain)
                .tint(.white)
                .navigationTitle("")
                .frame(width: width * 0.3)

                if let city = selectedCityForMap {
                    CityMapView(city: city)
                        .frame(width: width * 0.7)
                } else {
                    Text("Select a city")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.gray.opacity(0.1))
                }
            }
            .navigationDestination(item: $selectedCityForDetail) { city in
                CityDetailView(city: city)
            }
            .background(Color.purple.opacity(0.6))
            .toolbarBackground(Color.green.opacity(0.6), for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
        }
    }
}
