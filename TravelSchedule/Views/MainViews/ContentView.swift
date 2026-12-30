//
//  ContentView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 18.11.2026.
//

import SwiftUI

struct ContentView: View {
    
    // MARK: - Properties
    
    @State private var selectedTab = 0
    @AppStorage("isDarkMode") private var isDarkMode = false

    // MARK: - View
    
    var body: some View {
        TabView(selection: $selectedTab) {
            RouteSelectionView()
                .tabItem {
                    tabIcon(.scheduleTab, isSelected: selectedTab == 0)
                }
                .tag(0)

            SettingsView()
                .tabItem {
                    tabIcon(.settingsTab, isSelected: selectedTab == 1)
                }
                .tag(1)
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .tint(Color.ypBlack)
        .onAppear {
            // Для ревьюера: для проверки работы сервисов нужно раскомментировать нужный метод
            //testFetchStations()
            //testFetchCopyright()
            //testFetchNearestSettlement()
            //testFetchCarrier()
            //testFetchSchedule()
            //testSearchService()
            //testFetchThreadService()
            //testStationsList()
        }
    }
    
    // MARK: - Tab Icon

    private func tabIcon(
        _ resource: ImageResource,
        isSelected: Bool
    ) -> Image {
        if #available(iOS 26.0, *) {
            Image(
                uiImage: UIImage(resource: resource)
                    .withTintColor(
                        isSelected ? .ypBlack : .ypGray,
                        renderingMode: .alwaysOriginal
                    )
            )
        } else {
            Image(resource)
                .renderingMode(.template)
        }
    }
}

#Preview {
    ContentView()
}
