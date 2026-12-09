//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 06.12.2026.
//

import SwiftUI

struct SettingsView: View {
    let currentScreen: Int

    var body: some View {
        ZStack {
            Color.ypWhite
                .ignoresSafeArea()

            switch currentScreen {
            case 1:
                ErrorView(error: .server)
            case 2:
                ErrorView(error: .noInternet)
            default:
                Text("It's future \nSettings tab")
                    .multilineTextAlignment(.center)
            }
        }
    }
}

#Preview {
    SettingsView(currentScreen: 0)
}
