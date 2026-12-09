//
//  ContentView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 18.11.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @State private var settingsScreen = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            RouteSelectionView()
                .tabItem {
                    tabIcon(.scheduleTab, isSelected: selectedTab == 0)
                }
                .tag(0)

            SettingsView(currentScreen: settingsScreen)
                .tabItem {
                    tabIcon(.settingsTab, isSelected: selectedTab == 1)
                }
                .tag(1)
        }
        .tint(Color.ypBlack)
        .onChange(of: selectedTab) { oldValue, newValue in
            if oldValue == 1 && newValue == 0 {
                settingsScreen = (settingsScreen + 1) % 3
            }
        }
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
