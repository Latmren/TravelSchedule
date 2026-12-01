//
//  NearestStationsService.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 18.11.2026.
//

import Logging

typealias NearestStations = Components.Schemas.Stations

protocol NearestStationsServiceProtocol {
    func getNearestStations(lat: Double, lng: Double, distance: Int)
        async throws -> NearestStations
}

final class NearestStationsService: NearestStationsServiceProtocol {

    private let client: Client
    private let apiKey: String

    init(client: Client, apiKey: String) {
        self.client = client
        self.apiKey = apiKey
    }

    func getNearestStations(lat: Double, lng: Double, distance: Int)
        async throws -> NearestStations
    {
        let response = try await client.getNearestStations(
            query: .init(
                apikey: apiKey,
                lat: lat,
                lng: lng,
                distance: distance
            )
        )
        return try response.ok.body.json
    }
}

func testFetchStations() {
    Task {
        let logger = Logger(label: "TravelSchedule.fetchStations")
        do {
            let dependencies = try YandexRaspDependencies.make()

            let service = NearestStationsService(
                client: dependencies.client,
                apiKey: dependencies.apiKey
            )

            logger.info("Fetching stations...")
            let stations = try await service.getNearestStations(
                lat: TestServicesMocks.latitude,
                lng: TestServicesMocks.longitude,
                distance: TestServicesMocks.distance
            )

            print("Successfully fetched stations: \(stations)")  //оставил print для запуска с Canvas
        } catch {
            logger.error("Error fetching stations: \(error)")
        }
    }
}
