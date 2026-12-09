//
//  CityListView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct CityListView: View {

    @State private var searchString: String = ""
    @Binding var direction: RouteEndpoint?
    @Binding var isPresented: Bool
    var searchResults: [City] {
        if searchString.isEmpty {
            return mockCities
        } else {
            return mockCities.filter {
                $0.name.localizedCaseInsensitiveContains(searchString)
            }
        }
    }
    var body: some View {
        NavigationStack {
            VStack(spacing: 16){
                SearchBarView(searchText: $searchString)
                List(searchResults) { city in
                    NavigationLink(city.name, value: city)
                        .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
                .overlay {
                    if searchResults.isEmpty {
                        Text("Город не найден")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(.ypBlack)
                    }
                }
                .navigationDestination(for: City.self) { city in
                    StationsListView(
                        city: city,
                        direction: $direction,
                        isPresented: $isPresented
                    )
                }
                
                .navigationTitle("Выбор города")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            isPresented = false
                        } label: {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(.primary)
                        }
                    }
                }
                
                .navigationBarTitleDisplayMode(.inline)
            }.background(Color.ypWhite)
        }
    }
}

#Preview {
    CityListView(direction: .constant(nil), isPresented: .constant(true))
}
