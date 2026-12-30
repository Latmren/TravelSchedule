//
//  ProgressBar.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 13.12.2026.
//

import SwiftUI

struct ProgressBar: View {
    
    // MARK: - Properties
    
    let numberOfSections: Int
    let progress: CGFloat

    // MARK: - View
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(
                        width: geometry.size.width,
                        height: .progressBarHeight
                    )
                    .foregroundStyle(.ypWhiteUniversal)
                RoundedRectangle(cornerRadius: .progressBarCornerRadius)
                    .frame(
                        width: min(
                            progress * geometry.size.width,
                            geometry.size.width
                        ),
                        height: .progressBarHeight
                    )
                    .foregroundStyle(.ypBlue)
            }
            .mask {
                MaskView(numberOfSections: numberOfSections)
            }
        }
    }
}

// MARK: - Mask Views

private struct MaskView: View {
    var numberOfSections: Int
    var body: some View {
        HStack{
            ForEach(0..<numberOfSections, id: \.self) { _ in
                MaskFragmentView()
            }
        }
    }
}

private struct MaskFragmentView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: .progressBarCornerRadius)
            .frame(height: .progressBarHeight)
            .foregroundStyle(.ypWhiteUniversal)
    }
}

#Preview {
    Color.ypBlackUniversal
        .ignoresSafeArea()
        .overlay(
            ProgressBar(numberOfSections: 5, progress: 0.5)
                .padding()
        )
}
