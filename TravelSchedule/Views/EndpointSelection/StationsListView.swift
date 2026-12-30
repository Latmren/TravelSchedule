//
//  StationsListView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct StationsListView: View {
    
    // MARK: - Properties
    
    var city: City
    @State private var searchString: String = ""
    @Binding var direction: RouteEndpoint?
    @Binding var isPresented: Bool
    private var searchResults: [Station] {
        searchString.isEmpty
            ? city.stations
            : city.stations.filter {
                $0.name.localizedCaseInsensitiveContains(searchString)
            }

    }
    
    // MARK: - View

    var body: some View {
        VStack(spacing: LayoutConstants.spacing16) {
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
                        .font(.bold24)
                        .foregroundStyle(.ypBlack)
                }
            }
            .navigationTitle("Выбор станции")
        }.background(Color.ypWhite)
    }
}

#Preview {
    StationsListView(
        city: MockData.cities[0],
        direction: .constant(nil),
        isPresented: .constant(true)
    )
}
