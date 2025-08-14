//
//  CityDetailView.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 08/08/2025.
//
import SwiftUI
import MapKit
import AVFoundation

struct CityDetailView: View {
    @StateObject private var viewModel: CityDetailViewModel
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOverEnabled

    @State private var currentTime: Date = Date()

    init(city: City, repository: CityDetailRepositoryProtocol = CityDetailRepository()) {
        _viewModel = StateObject(wrappedValue: CityDetailViewModel(city: city, repository: repository))
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            LinearGradient(
                gradient: Gradient(colors: viewModel.isDayTime
                                   ? [Color.blue.opacity(0.5), Color.white]
                                   : [Color.blue.opacity(0.6), Color.purple.opacity(0.5)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("\(viewModel.city.name)")
                        .font(.largeTitle)
                        .bold()
                        .onTapGesture {
                            if let official = viewModel.extraDetailInfo?.name?.official {
                                let utterance = AVSpeechUtterance(string: official)
                                utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
                                AVSpeechSynthesizer().speak(utterance)
                            }
                        }

                    HStack {
                        Text("ID: \(viewModel.city.id) - Country: \(viewModel.city.country)")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.secondary)
                        if let flagEmoji = viewModel.extraDetailInfo?.flag {
                            Text(flagEmoji)
                                .font(.largeTitle)
                        }
                    }

                    Divider()

                    if let info = viewModel.extraDetailInfo {
                        if let capitalCities = info.capital, !capitalCities.isEmpty {
                            Text("Capital: \(capitalCities.joined(separator: ", "))")
                                .font(.title3)
                        }

                        if let population = info.population {
                            Text("Population: \(population)")
                                .font(.title3)
                        }
                    } else if viewModel.isLoading {
                        ProgressView("Loading extra info...")
                    } else if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                    }

                    Divider()
                    CityMapView(city: viewModel.city)
                        .navigationBarTitleDisplayMode(.inline)
                        .frame(height: 300)
                        .cornerRadius(12)
                }
                .padding()
            }

            Text(viewModel.isDayTime ? "☀️" : "🌙")
                .font(.largeTitle)
                .padding()

        }
        .task {
            await viewModel.loadExtraInfo()
        }
    }
}
