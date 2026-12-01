//
//  ThreadService.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 20.11.2026.
//

import Logging

typealias ThreadStationsResponse = Components.Schemas.ThreadStationsResponse

protocol ThreadServiceProtocol {
    func getRouteStations(uid: String)
        async throws -> ThreadStationsResponse
}

final class ThreadService: ThreadServiceProtocol {

    private let client: Client
    private let apiKey: String

    init(client: Client, apiKey: String) {
        self.client = client
        self.apiKey = apiKey
    }

    func getRouteStations(uid: String)
        async throws -> ThreadStationsResponse
    {

        let response = try await client.getRouteStations(
            query: .init(
                apikey: apiKey,
                uid: uid
            )
        )
        return try response.ok.body.json
    }
}

func testFetchThreadService() {
    Task {
        let logger = Logger(label: "TravelSchedule.fetchThreadService")
        do {
            let dependencies = try YandexRaspDependencies.make()

            let service = ThreadService(
                client: dependencies.client,
                apiKey: dependencies.apiKey
            )

            logger.info("Fetching route stations...")
            let stations = try await service.getRouteStations(
                uid: TestServicesMocks.uid
            )

            print("Successfully fetched route stations: \(stations)")  //оставил print для запуска с Canvas
        } catch {
            logger.error("Error fetching route stations: \(error)")
        }
    }
}
