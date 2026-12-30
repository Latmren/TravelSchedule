//
//  CarrierListView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct JourneyListView: View {
    
    // MARK: - Properties
    
    @Binding var isPresented: Bool
    @State private var showTimeTweaks = false
    @State private var selectedJourney: Journey?
    @State private var selectedPeriods: Set<DeparturePeriod> = []
    @State private var includeTransfers = true
    let from: RouteEndpoint
    let to: RouteEndpoint

    private var filteredJourneys: [Journey] {
        MockData.journeys.filter { journey in
            let hour = Calendar.current.component(
                .hour,
                from: journey.departure
            )

            let matchesRoute =
                journey.from.id == from.station.id
                && journey.to.id == to.station.id

            let matchesTime =
                selectedPeriods.isEmpty
                || selectedPeriods.contains { $0.hours.contains(hour) }

            let matchesTransfers =
                includeTransfers || !journey.hasTransfers

            return matchesRoute && matchesTime && matchesTransfers
        }
    }
    
    // MARK: - View

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("\(from.title) → \(to.title)")
                    .font(.bold24)
                    .padding(
                        EdgeInsets(
                            top: LayoutConstants.spacing16,
                            leading: LayoutConstants.spacing16,
                            bottom: 0,
                            trailing: LayoutConstants.spacing16
                        )
                    )

                ZStack(alignment: .bottom) {
                    List(filteredJourneys) { journey in
                        Button {
                            selectedJourney = journey
                        } label: {
                            JourneyRowView(journey: journey)
                        }
                        .buttonStyle(.plain)
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color.clear)
                        .listRowInsets(
                            EdgeInsets(
                                top: 4,
                                leading: 0,
                                bottom: 4,
                                trailing: 0
                            )
                        )
                    }
                    .listStyle(.plain)
                    .scrollIndicators(.hidden)
                    .contentMargins(.bottom, 66, for: .scrollContent)
                    .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding24))
                    .padding(.horizontal, LayoutConstants.spacing16)
                    .overlay {
                        if filteredJourneys.isEmpty {
                            Text("Вариантов нет")
                                .font(.bold24)
                                .foregroundStyle(.ypBlack)
                        }
                    }

                    ensureTime(
                        isPresented: $showTimeTweaks,
                        selectedPeriods: $selectedPeriods,
                        includeTransfers: $includeTransfers
                    ).offset(y: -2)
                }

            }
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
            .navigationDestination(item: $selectedJourney) { journey in
                CarrierDetailsView(journey: journey)
            }
            .background(Color.ypWhite)
        }
    }
    
    // MARK: - Private Views

    private func ensureTime(
        isPresented: Binding<Bool>,
        selectedPeriods: Binding<Set<DeparturePeriod>>,
        includeTransfers: Binding<Bool>
    ) -> some View {
        Button {
            isPresented.wrappedValue = true
        } label: {
            Text("Уточнить время")
                .foregroundStyle(.ypWhiteUniversal)
                .font(.bold17)
            if !selectedPeriods.wrappedValue.isEmpty
                || !includeTransfers.wrappedValue
            {
                Circle()
                    .fill(Color.ypRed)
                    .frame(width: 8, height: 8)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: LayoutConstants.height60)
        .background(Color.ypBlue)
        .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))
        .padding(.horizontal, LayoutConstants.spacing16)
        .fullScreenCover(isPresented: isPresented) {
            JourneyFiltersView(
                isPresented: isPresented,
                selectedPeriods: selectedPeriods,
                includeTransfers: includeTransfers
            )
        }
    }
}

#Preview {
    JourneyListView(
        isPresented: .constant(true),
        from: RouteEndpoint(
            city: MockData.cities[0],
            station: MockData.cities[0].stations[1]
        ),
        to: RouteEndpoint(
            city: MockData.cities[1],
            station: MockData.cities[1].stations[0]
        )
    )
}
