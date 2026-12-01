//
//  ScheduleService.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 20.11.2026.
//

import Logging

typealias StationScheduleResponse = Components.Schemas.ScheduleResponse

protocol ScheduleServiceProtocol {
    func getSchedule(stationCode: String)
        async throws -> StationScheduleResponse
}

final class ScheduleService: ScheduleServiceProtocol {

    private let client: Client
    private let apiKey: String

    init(client: Client, apiKey: String) {
        self.client = client
        self.apiKey = apiKey
    }

    func getSchedule(stationCode: String)
        async throws -> StationScheduleResponse
    {

        let response = try await client.getStationSchedule(
            query: .init(
                apikey: apiKey,
                station: stationCode
            )
        )
        return try response.ok.body.json
    }
}

func testFetchSchedule() {
    Task {
        let logger = Logger(label: "TravelSchedule.fetchSchedule")
        do {
            let dependencies = try YandexRaspDependencies.make()

            let service = ScheduleService(
                client: dependencies.client,
                apiKey: dependencies.apiKey
            )

            logger.info("Fetching schedule...")
            let schedule = try await service.getSchedule(
                stationCode: TestServicesMocks.stationCode
            )

            print("Successfully fetched schedule: \(schedule)")  //оставил print для запуска с Canvas
        } catch {
            logger.error("Error fetching schedule: \(error)")
        }
    }
}
