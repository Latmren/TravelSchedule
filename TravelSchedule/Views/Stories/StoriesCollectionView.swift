//
//  StoriesCollectionView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 22.12.2026.
//

import SwiftUI

struct StoriesCollectionView: View {
    let stories: [Story]
    let onStorySelected: (Int) -> Void
    

    var body: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            LazyHStack(alignment: .center, spacing: 12) {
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
                                .font(.system(size: 12))
                                .foregroundStyle(.ypWhiteUniversal)
                                .lineLimit(3).frame(
                                    maxWidth: .infinity,
                                    alignment: .leading
                                )
                                .fixedSize(horizontal: false, vertical: true)
                                .padding(.vertical, 16)
                                .padding(.horizontal, 8)
                        }.frame(width: 92, height: 140)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay {
                                RoundedRectangle(cornerRadius: 16)
                                    .strokeBorder(
                                        story.isViewed ? .clear : .ypBlue,
                                        lineWidth: 4
                                    )
                            }
                    }.buttonStyle(.plain)
                }

            }
            .fixedSize(horizontal: false, vertical: true)
            .padding(.vertical, 24)
            .padding(.horizontal, 16)
        }
    }
}

#Preview {
    StoriesCollectionView(stories: MockData.stories) { storyIndex in
        print("\(storyIndex)")
    }
}
