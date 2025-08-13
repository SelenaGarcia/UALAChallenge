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
    @StateObject private var viewModel: CityListViewModel
    @State private var selectedCityForMap: City?
    @State private var selectedCityForDetail: City?

    init(modelContext: ModelContext) {
        let repo = CityRepository(context: modelContext)
        let vm = CityListViewModel(repository: repo)
        vm.isLoading = true
        _viewModel = StateObject(wrappedValue: vm)
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading cities...")
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            } else {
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
            }
        }.task {
            await viewModel.loadCities()
        }
    }
}
