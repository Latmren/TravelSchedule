//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 06.12.2026.
//

import SwiftUI

struct SettingsView: View {
    @State private var showAgreement = false
    @AppStorage("isDarkMode") private var darkIsEnabled = false

    var body: some View {
        VStack(spacing: 0) {
            Toggle("Темная тема", isOn: $darkIsEnabled)
                .tint(.ypBlue)
                .foregroundStyle(.ypBlack)
                .frame(height: 60)
            Button {
                showAgreement = true
            } label: {
                HStack{
                    Text("Пользовательское соглашение")
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .foregroundStyle(.ypBlack)
                .frame(height: 60)
            }.fullScreenCover(isPresented: $showAgreement) {
                UserAgreementView()
            }

            Spacer()
            VStack(spacing: 16) {
                Text("Приложение использует API «Яндекс.Расписания»")
                    .font(.system(size: 12))
                Text("Версия 1.0 (beta)")
                    .font(.system(size: 12))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 24)
        .background(.ypWhite)
    }
}

#Preview {
    SettingsView()
}
