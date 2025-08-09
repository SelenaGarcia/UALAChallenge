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
    @Query(sort: [SortDescriptor(\City.name), SortDescriptor(\City.country)]) private var allCities: [City]

    @StateObject private var viewModel = CityListViewModel()

    @State private var selectedCityForMap: City?
    @State private var selectedCityForDetail: City?

    var body: some View {
        GeometryReader { geometry in
            if geometry.size.width > 600 {
                LandscapeCityList(
                    cities: allCities,
                    viewModel: viewModel,
                    selectedCityForMap: $selectedCityForMap,
                    selectedCityForDetail: $selectedCityForDetail,
                    width: geometry.size.width
                )
            } else {
                PortraitCityList(
                    cities: allCities,
                    viewModel: viewModel,
                    selectedCityForMap: $selectedCityForMap,
                    selectedCityForDetail: $selectedCityForDetail
                )
            }
        }
        .onAppear {
            viewModel.loadSampleCitiesIfNeeded(existing: allCities)
        }
    }
}

