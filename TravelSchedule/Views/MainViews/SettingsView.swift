//
//  SettingsView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 06.12.2026.
//

import SwiftUI

struct SettingsView: View {
    
    // MARK: - Properties
    
    @State private var showAgreement = false
    @AppStorage("isDarkMode") private var darkIsEnabled = false
    
    // MARK: - View

    var body: some View {
        VStack(spacing: 0) {
            Toggle("Темная тема", isOn: $darkIsEnabled)
                .tint(.ypBlue)
                .foregroundStyle(.ypBlack)
                .frame(height: LayoutConstants.height60)
            Button {
                showAgreement = true
            } label: {
                HStack{
                    Text("Пользовательское соглашение")
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .foregroundStyle(.ypBlack)
                .frame(height: LayoutConstants.height60)
            }.fullScreenCover(isPresented: $showAgreement) {
                UserAgreementView()
            }

            Spacer()
            VStack(spacing: LayoutConstants.spacing16) {
                Text("Приложение использует API «Яндекс.Расписания»")
                    .font(.regular12)
                Text("Версия 1.0 (beta)")
                    .font(.regular12)
            }
        }
        .padding(.horizontal, LayoutConstants.spacing16)
        .padding(.vertical, LayoutConstants.spacing24)
        .background(.ypWhite)
    }
}

#Preview {
    SettingsView()
}
