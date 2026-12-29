//
//  CarrierInfo.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 28.12.2026.
//

struct CarrierInfo: Identifiable {
    let code: Int
    let title: String
    let logo: String?
    let email: String?
    let phone: String?

    var id: Int { code }
}

extension CarrierInfo {
    init?(carrier: Components.Schemas.Carrier) {
        guard let code = carrier.code,
              let title = carrier.title else {
            return nil
        }

        self.init(
            code: code,
            title: title,
            logo: carrier.logo,
            email: carrier.email,
            phone: carrier.phone
        )
    }
}
