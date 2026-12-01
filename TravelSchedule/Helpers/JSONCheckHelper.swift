//
//  JSONCheckHelper.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 21.11.2026.
//
import Foundation

func debugScheduleResponse(uid: String) {
    Task {
        do {
            let dependencies = try YandexRaspDependencies.make()

            guard var components = URLComponents(
                string: "https://api.rasp.yandex.net/v3.0/thread/"
            ) else { return }

            components.queryItems = [
                URLQueryItem(name: "apikey", value: dependencies.apiKey),
                URLQueryItem(name: "uid", value: uid),
                URLQueryItem(name: "format", value: "json")
            ]
            
            guard let unwrappedURL = components.url else{
                print("Failed to construct request URL")
                return
            }

            let (data, response) = try await URLSession.shared.data(
                from: unwrappedURL
            )

            let status = (response as? HTTPURLResponse)?.statusCode
            print("HTTP status:", status ?? 0)

            let rawJSON = String(decoding: data, as: UTF8.self)
            print(rawJSON)

        } catch {
            print("Debug request failed: \(error)")
        }
    }
}
