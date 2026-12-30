//
//  StoriesTabView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 14.12.2026.
//

import SwiftUI

private enum StoryControl {
    case back
    case forward
}

struct StoriesTabView: View {
    
    // MARK: - Properties
    
    let stories: [Story]
    @Binding var currentStoryIndex: Int
    
    
    // MARK: - View

    var body: some View {
        GeometryReader { geometry in
            TabView(selection: $currentStoryIndex) {
                ForEach(stories) { story in
                    StoryView(story: story)
                        .tag(story.id)
                        .onTapGesture { location in
                            if location.x < geometry.size.width / 2 {
                                didTapStory(.back)
                            } else {
                                didTapStory(.forward)
                            }

                        }
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
        }
    }
    
    // MARK: - Story Navigation

    private func didTapStory(_ control: StoryControl) {
        switch control {
        case .forward:
            currentStoryIndex = min(currentStoryIndex + 1, stories.count - 1)
        case .back:
            currentStoryIndex = max(currentStoryIndex - 1, 0)
        }
    }
}

#Preview {
    StoriesTabView(stories: MockData.stories, currentStoryIndex: .constant(0))
}
