//
//  StationsListView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct StationsListView: View {
    var city: City
    @State private var searchString: String = ""
    @Binding var direction: RouteEndpoint?
    @Binding var isPresented: Bool
    var searchResults: [Station] {
        if searchString.isEmpty {
            return city.stations
        } else {
            return city.stations.filter {
                $0.name.localizedCaseInsensitiveContains(searchString)
            }
        }
    }

    var body: some View {
        VStack(spacing: 16) {
            SearchBarView(searchText: $searchString)
            List(searchResults) { station in
                Button(station.name) {
                    direction = RouteEndpoint(city: city, station: station)
                    isPresented = false

                }.listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .overlay {
                if searchResults.isEmpty {
                    Text("Станция не найдена")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.ypBlack)
                }
            }
            .navigationTitle("Выбор станции")
        }.background(Color.ypWhite)
    }
}

#Preview {
    StationsListView(
        city: mockCities[0],
        direction: .constant(nil),
        isPresented: .constant(true)
    )
}
