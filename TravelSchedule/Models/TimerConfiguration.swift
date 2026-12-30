//
//  TimerConfiguration.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 14.12.2026.
//
import Foundation

struct TimerConfiguration {
    let storiesCount: Int
    let timerTickInterval: TimeInterval
    let progressPerTick: CGFloat

    init(
        storiesCount: Int,
        secondsPerStory: TimeInterval = 10,
        timerTickInterval: TimeInterval = 0.05
    ) {
        self.storiesCount = storiesCount
        self.timerTickInterval = timerTickInterval
        
        let progressPerStory = 1.0 / CGFloat(storiesCount)
        let progressPerSecond = progressPerStory / secondsPerStory

        self.progressPerTick = progressPerSecond * timerTickInterval
    }
}
