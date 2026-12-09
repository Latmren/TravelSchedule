//
//  CheckboxToggleStyle.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//


import SwiftUI

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack {
                configuration.label

                Spacer()

                Image(systemName: configuration.isOn
                      ? SystemIcon.checkboxSelected.rawValue
                      : SystemIcon.checkboxUnselected.rawValue)
                    .font(.system(size: 24))
            }
            .foregroundStyle(.ypBlack)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(configuration.isOn ? .isSelected : [])
    }
}
