//
//  RouteEndpoint.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//


struct RouteEndpoint: Hashable {
    let city: City
    let station: Station

    var title: String {
        "\(city.name) (\(station.name))"
    }
}