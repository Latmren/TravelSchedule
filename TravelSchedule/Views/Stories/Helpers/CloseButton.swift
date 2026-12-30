//
//  CloseButton.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 13.12.2026.
//
import SwiftUI

struct CloseButton: View {
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Image(.closeButton)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 30, height: 30)
        .background(.ypBlackUniversal)
        .clipShape(Circle())
    }
}

#Preview {
    CloseButton {
        print("Closed")
    }
}
