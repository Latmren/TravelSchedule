//
//  ErrorView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//


import SwiftUI

struct ErrorView: View {
    let error: AppError

    var body: some View {
        ZStack {
            Color.ypWhite
                .ignoresSafeArea()

            VStack(spacing: 16) {
                Image(error.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 223, height: 223)

                Text(error.title)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(.ypBlack)
            }
        }
    }
}

#Preview("Server Error") {
    ErrorView(error: .server)
}

#Preview("No Internet") {
    ErrorView(error: .noInternet)
}
