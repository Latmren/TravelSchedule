//
//  AppError.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI


enum AppError {
    case server
    case noInternet

    var title: String {
        switch self {
        case .server: "Ошибка сервера"
        case .noInternet: "Нет интернета"
        }
    }

    var image: ImageResource {
        switch self {
        case .server: .serverErrorIcon
        case .noInternet: .noInternetErrorIcon
        }
    }
}
