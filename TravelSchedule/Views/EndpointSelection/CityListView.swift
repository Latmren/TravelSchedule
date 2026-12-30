//
//  CityListView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct CityListView: View {
    
    // MARK: - Properties

    @State private var searchString: String = ""
    @Binding var direction: RouteEndpoint?
    @Binding var isPresented: Bool
    private var searchResults: [City] {
        searchString.isEmpty
            ? MockData.cities
            : MockData.cities.filter {
                $0.name.localizedCaseInsensitiveContains(searchString)
            }
    }
    
    // MARK: - View
    
    var body: some View {
        NavigationStack {
            VStack(spacing: LayoutConstants.spacing16) {
                SearchBarView(searchText: $searchString)
                List(searchResults) { city in
                    NavigationLink(city.name, value: city)
                        .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
                .overlay {
                    if searchResults.isEmpty {
                        Text("Город не найден")
                            .font(.bold24)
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
                            Image(systemName: SystemIcon.back.rawValue)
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
