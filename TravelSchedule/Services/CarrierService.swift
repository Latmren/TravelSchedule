//
//  CarrierService.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 20.11.2026.
//

import Logging

typealias CarrierResponse = Components.Schemas.CarrierResponse

protocol CarrierServiceProtocol {
    func getCarrier(carrierCode: String)
        async throws -> CarrierResponse
}

final class CarrierService: CarrierServiceProtocol {

    private let client: Client
    private let apiKey: String

    init(client: Client, apiKey: String) {
        self.client = client
        self.apiKey = apiKey
    }

    func getCarrier(carrierCode: String)
        async throws -> CarrierResponse
    {

        let response = try await client.getCarrierInfo(
            query: .init(
                apikey: apiKey,
                code: carrierCode
            )
        )
        return try response.ok.body.json
    }
}

func testFetchCarrier() {
    Task {
        let logger = Logger(label: "TravelSchedule.fetchCarrier")
        do {
            let dependencies = try YandexRaspDependencies.make()

            let service = CarrierService(
                client: dependencies.client,
                apiKey: dependencies.apiKey
            )

            logger.info("Fetching carrier...")
            let carrier = try await service.getCarrier(
                carrierCode: TestServicesMocks.carrierCode
            )

            print("Successfully fetched carrier: \(carrier)")  //оставил print для запуска с Canvas
        } catch {
            logger.error("Error fetching carrier: \(error)")
        }
    }
}
