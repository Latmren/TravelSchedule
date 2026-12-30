//
//  StoriesView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 13.12.2026.
//

import SwiftUI

struct StoriesView: View {
    
    // MARK: - Properties

    @Binding var stories: [Story]
    private var timerConfiguration: TimerConfiguration {
        .init(storiesCount: stories.count)
    }

    @Environment(\.dismiss) private var dismiss
    @State private var currentStoryIndex: Int
    
    // MARK: - Initialization

    init(stories: Binding<[Story]>, initialStoryIndex: Int = 0) {
        _stories = stories
        _currentStoryIndex = State(initialValue: initialStoryIndex)
    }
    
    // MARK: - View

    var body: some View {
        ZStack(alignment: .topTrailing) {
            StoriesTabView(
                stories: stories,
                currentStoryIndex: $currentStoryIndex
            )
            .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding40))

            StoriesProgressBar(
                storiesCount: stories.count,
                timerConfiguration: timerConfiguration,
                onStoryCompleted: {
                    guard currentStoryIndex < stories.count - 1 else {
                        dismiss()
                        return
                    }
                    withAnimation {
                        currentStoryIndex += 1
                    }
                },
                currentStoryIndex: currentStoryIndex
            )
            CloseButton(action: { dismiss() })
                .padding(.top, 57)
                .padding(.trailing, LayoutConstants.spacing12)
        }
        .onAppear{
            stories[currentStoryIndex].isViewed = true
        }
        .onChange(of: currentStoryIndex, { _, newValue in
            stories[newValue].isViewed = true
        })
        .background(.ypBlackUniversal)
        .preferredColorScheme(.dark)
    }

}

#Preview {
    StoriesView(
        stories: .constant(MockData.stories)
    )
}
