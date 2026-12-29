//
//  MockData.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import UIKit

struct MockData {

    private static let dateFormatter = ISO8601DateFormatter()
    

    static let story1 = Story(
        id: 0,
        backgroundImage: .story01Page01,
        previewImage: .story01Preview,
        titleText: "Люди дороги",
        bodyText: "За каждым маршрутом стоит машинист и команда, которая заботится о безопасной дороге."
    )

    static let story2 = Story(
        id: 1,
        backgroundImage: .story02Page01,
        previewImage: .story02Preview,
        titleText: "Проводник рядом",
        bodyText: "Проводник встречает пассажиров, помогает с посадкой и делает поездку комфортнее."
    )

    static let story3 = Story(
        id: 2,
        backgroundImage: .story03Page01,
        previewImage: .story03Preview,
        titleText: "Встречи в пути",
        bodyText: "У каждого своя дорога. Иногда случайный разговор становится лучшим воспоминанием о поездке."
    )

    static let story4 = Story(
        id: 3,
        backgroundImage: .story04Page01,
        previewImage: .story04Preview,
        titleText: "Ваше купе",
        bodyText: "Выберите удобное место заранее, чтобы спокойно устроиться и наслаждаться дорогой."
    )

    static let story5 = Story(
        id: 4,
        backgroundImage: .story05Page01,
        previewImage: .story05Preview,
        titleText: "Зимний маршрут",
        bodyText: "Снежные леса, тихие станции и красивые виды за окном. Зима создана для поездок."
    )

    static let story6 = Story(
        id: 5,
        backgroundImage: .story06Page01,
        previewImage: .story06Preview,
        titleText: "За город",
        bodyText: "Откройте небольшие станции и зелёные пейзажи. Иногда лучший отдых совсем рядом."
    )

    static let story7 = Story(
        id: 6,
        backgroundImage: .story07Page02,
        previewImage: .story07Preview,
        titleText: "Вкусные места",
        bodyText: "Загляните на местный рынок, попробуйте сезонные продукты и узнайте вкус нового города."
    )

    static let story8 = Story(
        id: 7,
        backgroundImage: .story08Page01,
        previewImage: .story08Preview,
        titleText: "Музыка в пути",
        bodyText: "Живая музыка, попутчики и знакомые мелодии превращают обычную дорогу в историю."
    )

    static let story9 = Story(
        id: 8,
        backgroundImage: .story09Page01,
        previewImage: .story09Preview,
        titleText: "Время в пути",
        bodyText: "Возьмите любимую книгу и отправляйтесь навстречу новым местам и впечатлениям."
    )

    static let stories: [Story] = [
        story1, story2, story3,
        story4, story5, story6,
        story7, story8, story9
    ]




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
    
    
    
    
    static let carriers: [Components.Schemas.Carrier] = [
        Components.Schemas.Carrier(
            code: 900001,
            contacts: nil,
            url: "https://www.rzd.ru/",
            title: "ОАО «РЖД»",
            phone: "+7 (800) 000-00-01",
            address: nil,
            logo: "https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/RZD.svg/960px-RZD.svg.png",
            email: "rzd@example.com",
            codes: nil
        ),
        Components.Schemas.Carrier(
            code: 900002,
            contacts: nil,
            url: "https://www.fpc.ru/",
            title: "АО «ФПК»",
            phone: "+7 (800) 000-00-02",
            address: nil,
            logo: "https://upload.wikimedia.org/wikipedia/commons/6/6b/Federalpkrzd.png",
            email: nil,
            codes: nil
        ),
        Components.Schemas.Carrier(
            code: 900003,
            contacts: nil,
            url: "https://grandtrain.ru/",
            title: "АО ТК «Гранд Сервис Экспресс»",
            phone: "+7 (800) 000-00-03",
            address: nil,
            logo: "https://joy-tex.ru/image/cachewebp/gallery_rb/catalog/portfolio/grand-servis-ekspress-rzhd/grand-servis-ekspress-rzhd-foto-000-600x6000HA.webp",
            email: "gse@example.com",
            codes: nil
        )
    ]

    static func carrier(for code: Int) -> CarrierInfo? {
        guard let carrier = carriers.first(where: { $0.code == code }) else {
            return nil
        }

        return CarrierInfo(carrier: carrier)
    }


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
