//
//  ContentView.swift
//  Umbrella
//
//  Created by Vikas Saini on 2026-04-17.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    let service: WeatherService = WeatherService()
    @StateObject private var viewModel: ContentViewModel = ContentViewModel()
    @State private var weather: WeatherResponse?
    @Environment(\.modelContext) private var modelContext
    @Query private var savedCities: [SavedCity]
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // 2. Display each city in your list
                    ForEach(viewModel.weatherCityList, id: \.location.name) { city in
                        NavigationLink(destination: WeatherDetailView(weather: city)) {
                            WeatherTileView(
                                cityName: city.location.name,
                                time: String(city.location.localtime.split(separator: " ")[1]),
                                condition: city.current.condition.text,
                                temperature: Int(city.current.tempC),
                                highTemp: Int(city.current.tempC),
                            )
                        }
                    }
                }
                .padding()
            }
            
            .task {
                
            }
            Spacer()
        }
        .searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always)){
            ForEach(viewModel.filteredCities, id: \.self) { suggestion in
                Text(suggestion)
                    .searchCompletion(suggestion)
                    
            }
        }
        .onChange(of: viewModel.searchText) {
            viewModel.updateSuggestions()
            print(viewModel.$filteredCities)
            
        }
        .onSubmit(of: .search) {
            Task {
                await fetchWeather()
            }
        }
        Spacer()
    }
    private func fetchWeather() async {
        do {
            let weather = try await service.getWeather(city: viewModel.searchText)
            viewModel.weatherCityList.append(weather)
            viewModel.searchText = ""
        } catch {
            print("Error fetching weather: \(error)")
        }
    }
}


#Preview {
    ContentView()
}
