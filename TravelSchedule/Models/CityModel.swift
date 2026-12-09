//
//  City.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//


struct City: Identifiable, Hashable {
    let id: String
    let name: String
    let stations: [Station]
}