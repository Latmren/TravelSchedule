//
//  StoriesProgressBar.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 14.12.2026.
//

import Combine
import SwiftUI

struct StoriesProgressBar: View {
    
    // MARK: - Properties
    
    let storiesCount: Int
    let timerConfiguration: TimerConfiguration
    let onStoryCompleted: () -> Void
    let currentStoryIndex: Int
    @State private var currentProgress: CGFloat
    @State private var timer: Timer.TimerPublisher
    @State private var cancellable: Cancellable?
    
    // MARK: - Initialization

    init(
        storiesCount: Int,
        timerConfiguration: TimerConfiguration,
        onStoryCompleted: @escaping () -> Void,
        currentStoryIndex: Int,
    ) {
        self.storiesCount = storiesCount
        self.timerConfiguration = timerConfiguration
        self.onStoryCompleted = onStoryCompleted
        self.currentStoryIndex = currentStoryIndex
        self._currentProgress = State(
            initialValue: timerConfiguration.progress(
                for: currentStoryIndex
            )
        )
        self.timer = Self.makeTimer(configuration: timerConfiguration)
    }
    
    // MARK: - View

    var body: some View {
        ProgressBar(numberOfSections: storiesCount, progress: currentProgress)
            .padding(.top, 30)
            .padding(.horizontal, LayoutConstants.spacing12)
            .onAppear {
                timer = Self.makeTimer(configuration: timerConfiguration)
                cancellable = timer.connect()
            }
            .onDisappear {
                cancellable?.cancel()
            }
            .onReceive(timer) { _ in
                timerTick()
            }.onChange(of: currentStoryIndex) { _, newIndex in
                withAnimation {
                    currentProgress = timerConfiguration.progress(for: newIndex)
                }
            }
    }
    
    // MARK: - Timer Logic
    
    private func timerTick() {
        withAnimation(.linear(duration: timerConfiguration.timerTickInterval)) {
            currentProgress = timerConfiguration.nextProgress(
                progress: currentProgress
            )
        }
        guard currentProgress != 1 else {
            cancellable?.cancel()
            onStoryCompleted()
            return
        }
        if timerConfiguration.index(for: currentProgress) > currentStoryIndex {
            onStoryCompleted()
        }
    }
}

extension StoriesProgressBar {
    
    // MARK: - Timer Setup
    
    private static func makeTimer(configuration: TimerConfiguration)
        -> Timer.TimerPublisher
    {
        Timer.publish(
            every: configuration.timerTickInterval,
            on: .main,
            in: .common
        )
    }
}
#Preview {
    StoriesProgressBar(
        storiesCount: 3,
        timerConfiguration: TimerConfiguration(storiesCount: 3),
        onStoryCompleted: {
            print("Story completed")
        },
        currentStoryIndex: 1
    )
}
