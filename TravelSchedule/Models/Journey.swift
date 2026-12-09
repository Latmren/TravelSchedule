//
//  Journey.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//


import Foundation

struct Journey: Identifiable, Hashable {
    let id: String
    let from: Station
    let to: Station
    let carrierName: String
    let carrierCode: Int
    let logoName: String
    let departure: Date
    let arrival: Date
    let hasTransfers: Bool

    var duration: TimeInterval {
        arrival.timeIntervalSince(departure)
    }
}