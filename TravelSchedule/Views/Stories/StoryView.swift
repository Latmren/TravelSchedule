//
//  StoryView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 13.12.2026.
//

import SwiftUI

struct StoryView: View {
    let story: Story
    var body: some View {
        ZStack(alignment: .bottom) {
            Color.ypBlackUniversal
                .overlay {
                    Image(uiImage: story.backgroundImage)
                        .resizable()
                        .scaledToFill()
                }
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding40))

            VStack(alignment: .leading, spacing: LayoutConstants.spacing16) {
                Text(story.titleText)
                    .font(.bold34)
                    .foregroundStyle(.ypWhiteUniversal)
                    .lineLimit(2)
                Text(story.bodyText)
                    .font(.regular20)
                    .foregroundStyle(.ypWhiteUniversal)
                    .lineLimit(3)
            }.frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.vertical, LayoutConstants.spacing40)
                .padding(.horizontal, LayoutConstants.spacing16)
        }
    }
}

#Preview {
    StoryView(story: MockData.story7)
}
