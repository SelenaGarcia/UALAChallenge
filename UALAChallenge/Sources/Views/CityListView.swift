//
//  CityListView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//

import SwiftUI
import MapKit
import SwiftData

struct CityListView: View {
    @Environment(\.modelContext) private var modelContext

    @StateObject private var viewModel = CityListViewModel()

    @State private var selectedCityForMap: City?
    @State private var selectedCityForDetail: City?

    var body: some View {
        GeometryReader { geometry in
            if geometry.size.width > 600 {
                LandscapeCityList(
                    cities: viewModel.filteredCities,
                    viewModel: viewModel,
                    selectedCityForMap: $selectedCityForMap,
                    selectedCityForDetail: $selectedCityForDetail,
                    width: geometry.size.width
                )
            } else {
                PortraitCityList(
                    cities: viewModel.filteredCities,
                    viewModel: viewModel,
                    selectedCityForMap: $selectedCityForMap,
                    selectedCityForDetail: $selectedCityForDetail
                )
            }
        }
        .task {
            await viewModel.loadCities()
        }
    }
}

