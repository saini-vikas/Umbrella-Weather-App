//
//  WeatherView.swift
//  Umbrella
//
//  Created by Vikas Saini on 2026-04-20.
//

import SwiftUI

struct WeatherDetailView: View {
    let weather: WeatherResponse?

    var body: some View {
        VStack(spacing: 12) {
            Text(weather!.location.name)
                .font(.largeTitle)
                .bold()

            Text("\(weather!.current.tempC, specifier: "%.1f")°C")
                .font(.system(size: 48, weight: .semibold))

            Text(weather!.current.condition.text)
                .font(.title3)

            Text(weather!.location.localtime)
                .foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle("Weather")
    }
}

#Preview {
    WeatherDetailView(weather: nil)
}
