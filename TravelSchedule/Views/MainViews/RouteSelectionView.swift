//
//  ScheduleView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 06.12.2026.
//

import SwiftUI

struct RouteSelectionView: View {
    
    // MARK: - Properties
    
    @State private var from: RouteEndpoint?
    @State private var to: RouteEndpoint?
    @State private var stories = MockData.stories
    @State private var showFromCities = false
    @State private var showToCities = false
    @State private var showJourneys = false
    @State private var selectedStoryIndex = 0
    @State private var isStoriesPresented = false
    
    // MARK: - View

    var body: some View {
        let initialStoryIndex = selectedStoryIndex
        
        VStack(spacing: LayoutConstants.spacing20) {
            StoriesCollectionView(stories: stories) { selectedIndex in
                selectedStoryIndex = selectedIndex
                isStoriesPresented = true
            }
            HStack(spacing: LayoutConstants.spacing16) {

                VStack(spacing: 0) {
                    directionButton(
                        "Откуда",
                        direction: $from,
                        isPresented: $showFromCities
                    )
                    directionButton(
                        "Куда",
                        direction: $to,
                        isPresented: $showToCities
                    )
                }
                .frame(height: 96)
                .background(Color.ypWhiteUniversal)
                .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))

                reverseButton()
            }
            .padding()
            .background(Color.ypBlue)
            .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))
            .padding(.horizontal, LayoutConstants.spacing16)

            if let from, let to {
                searchButton(isPresented: $showJourneys, from: from, to: to)
            }

            Spacer()
        }
        .fullScreenCover(isPresented: $isStoriesPresented) {
            StoriesView(
                stories: $stories,
                initialStoryIndex: initialStoryIndex
            )
        }
        
        .background(Color.ypWhite)
    }
    
    // MARK: - Actions

    private func swap() {
        (from, to) = (to, from)
    }
    
    // MARK: - View Builders

    private func directionButton(
        _ title: String,
        direction: Binding<RouteEndpoint?>,
        isPresented: Binding<Bool>
    ) -> some View {
        Button {
            isPresented.wrappedValue = true
        } label: {
            Text(
                direction.wrappedValue?.title ?? title
            )
            .font(.regular17)
            .foregroundStyle(
                direction.wrappedValue != nil ? .ypBlackUniversal : .ypGray
            )
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(LayoutConstants.spacing14)
        }
        .frame(height: 48)
        .fullScreenCover(isPresented: isPresented) {
            CityListView(direction: direction, isPresented: isPresented)
        }
    }

    private func searchButton(
        isPresented: Binding<Bool>,
        from: RouteEndpoint,
        to: RouteEndpoint
    ) -> some View {
        Button {
            isPresented.wrappedValue = true
        } label: {
            Text("Найти")
                .foregroundStyle(.ypWhiteUniversal)
                .padding()
                .font(.bold17)
        }
        .frame(width: 150)
        .background(Color.ypBlue)
        .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))
        .fullScreenCover(isPresented: isPresented) {
            JourneyListView(isPresented: isPresented, from: from, to: to)
        }
    }

    private func reverseButton() -> some View {
        Button {
            swap()
        } label: {
            Image(.reverseButton)
        }
        .frame(width: 36, height: 36)
        .background(Color.ypWhiteUniversal)
        .clipShape(Circle())
    }
}

#Preview {
    RouteSelectionView()
}
