//
//  StoriesCollectionView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 22.12.2026.
//

import SwiftUI

// MARK: - Constants

private enum Constants {
    static let storyHeight: CGFloat = 140
    static let storyWidth: CGFloat = 92
}

struct StoriesCollectionView: View {
    
    // MARK: - Properties
    
    let stories: [Story]
    let onStorySelected: (Int) -> Void
    
    // MARK: - View

    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .center, spacing: LayoutConstants.spacing12) {
                ForEach(Array(stories.enumerated()), id: \.element.id) {
                    index,
                    story in
                    Button {
                        onStorySelected(index)
                    } label: {
                        ZStack(alignment: .bottom) {
                            Color.clear
                                .overlay {
                                    Image(uiImage: story.previewImage)
                                        .resizable()
                                        .scaledToFill()
                                        .opacity(story.isViewed ? 0.5 : 1)
                                }

                            Text(story.titleText)
                                .font(.regular12)
                                .foregroundStyle(.ypWhiteUniversal)
                                .lineLimit(3).frame(
                                    maxWidth: .infinity,
                                    alignment: .leading
                                )
                                .fixedSize(horizontal: false, vertical: true)
                                .padding(.vertical, LayoutConstants.spacing16)
                                .padding(.horizontal, LayoutConstants.spacing8)
                        }.frame(width: Constants.storyWidth, height: Constants.storyHeight)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))
                            .overlay {
                                RoundedRectangle(cornerRadius: LayoutConstants.rounding16)
                                    .strokeBorder(
                                        story.isViewed ? .clear : .ypBlue,
                                        lineWidth: 4
                                    )
                            }
                    }.buttonStyle(.plain)
                }

            }
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, LayoutConstants.spacing24)
            .padding(.horizontal, LayoutConstants.spacing16)
        }
    }
}

#Preview {
    StoriesCollectionView(stories: MockData.stories) { storyIndex in
        print("\(storyIndex)")
    }
}
