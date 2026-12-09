//
//  MockData.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import Foundation

struct MockData {

    private static let dateFormatter = ISO8601DateFormatter()

    static let cities: [City] = [
        City(
            id: "mock-city-001",
            name: "Москва",
            stations: [
                Station(id: "mock-station-001", name: "Казанский вокзал"),
                Station(id: "mock-station-002", name: "Ленинградский вокзал"),
                Station(id: "mock-station-003", name: "Ярославский вокзал"),
                Station(id: "mock-station-004", name: "Курский вокзал"),
                Station(id: "mock-station-005", name: "Белорусский вокзал"),
            ]
        ),
        City(
            id: "mock-city-002",
            name: "Санкт-Петербург",
            stations: [
                Station(id: "mock-station-006", name: "Московский вокзал"),
                Station(id: "mock-station-007", name: "Ладожский вокзал"),
                Station(id: "mock-station-008", name: "Балтийский вокзал"),
                Station(id: "mock-station-009", name: "Витебский вокзал"),
                Station(id: "mock-station-010", name: "Финляндский вокзал"),
            ]
        ),
        City(
            id: "mock-city-003",
            name: "Сочи",
            stations: [
                Station(id: "mock-station-011", name: "Сочи"),
                Station(id: "mock-station-012", name: "Адлер"),
                Station(id: "mock-station-013", name: "Хоста"),
                Station(id: "mock-station-014", name: "Лазаревская"),
            ]
        ),
        City(
            id: "mock-city-004",
            name: "Краснодар",
            stations: [
                Station(id: "mock-station-015", name: "Краснодар-1"),
                Station(id: "mock-station-016", name: "Краснодар-2"),
                Station(id: "mock-station-017", name: "Пашковская"),
            ]
        ),
        City(
            id: "mock-city-005",
            name: "Казань",
            stations: [
                Station(id: "mock-station-018", name: "Казань-Пассажирская"),
                Station(id: "mock-station-019", name: "Восстание-Пассажирская"),
                Station(id: "mock-station-020", name: "Аметьево"),
            ]
        ),
    ]

    static let journeys: [Journey] = {
        let moscow = cities[0].stations[1]
        let petersburg = cities[1].stations[0]

        return [
            Journey(
                id: "mock-journey-001",
                from: moscow,
                to: petersburg,
                carrierName: "РЖД",
                carrierCode: 900001,
                logoName: "rzd",
                departure: mockDate("2027-01-14T02:00:00+03:00"),
                arrival: mockDate("2027-01-14T10:00:00+03:00"),
                hasTransfers: false
            ),
            Journey(
                id: "mock-journey-002",
                from: moscow,
                to: petersburg,
                carrierName: "ФПК",
                carrierCode: 900002,
                logoName: "fpk",
                departure: mockDate("2027-01-14T06:30:00+03:00"),
                arrival: mockDate("2027-01-14T16:30:00+03:00"),
                hasTransfers: true
            ),
            Journey(
                id: "mock-journey-003",
                from: moscow,
                to: petersburg,
                carrierName: "РЖД",
                carrierCode: 900001,
                logoName: "rzd",
                departure: mockDate("2027-01-14T09:15:00+03:00"),
                arrival: mockDate("2027-01-14T13:15:00+03:00"),
                hasTransfers: false
            ),
            Journey(
                id: "mock-journey-004",
                from: moscow,
                to: petersburg,
                carrierName: "ФПК",
                carrierCode: 900002,
                logoName: "fpk",
                departure: mockDate("2027-01-14T14:00:00+03:00"),
                arrival: mockDate("2027-01-15T00:00:00+03:00"),
                hasTransfers: true
            ),
            Journey(
                id: "mock-journey-005",
                from: moscow,
                to: petersburg,
                carrierName: "РЖД",
                carrierCode: 900001,
                logoName: "rzd",
                departure: mockDate("2027-01-14T17:20:00+03:00"),
                arrival: mockDate("2027-01-14T21:20:00+03:00"),
                hasTransfers: false
            ),
            Journey(
                id: "mock-journey-006",
                from: moscow,
                to: petersburg,
                carrierName: "Гранд Сервис Экспресс",
                carrierCode: 900003,
                logoName: "gse",
                departure: mockDate("2027-01-14T23:10:00+03:00"),
                arrival: mockDate("2027-01-15T08:10:00+03:00"),
                hasTransfers: false
            ),
            Journey(
                id: "mock-journey-007",
                from: petersburg,
                to: moscow,
                carrierName: "РЖД",
                carrierCode: 900001,
                logoName: "rzd",
                departure: mockDate("2027-01-14T08:00:00+03:00"),
                arrival: mockDate("2027-01-14T12:00:00+03:00"),
                hasTransfers: false
            ),
            Journey(
                id: "mock-journey-008",
                from: petersburg,
                to: moscow,
                carrierName: "ФПК",
                carrierCode: 900002,
                logoName: "fpk",
                departure: mockDate("2027-01-14T21:30:00+03:00"),
                arrival: mockDate("2027-01-15T07:30:00+03:00"),
                hasTransfers: true
            ),
        ]
    }()

    private static func mockDate(_ value: String) -> Date {
        guard let date = dateFormatter.date(from: value) else {
            preconditionFailure("Invalid mock date: \(value)")
        }

        return date
    }
}
