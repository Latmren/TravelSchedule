//
//  CarrierDetailsView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI

struct CarrierDetailsView: View {
    let journey: Journey
    private var carrier: CarrierInfo? {
        MockData.carrier(for: journey.carrierCode)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ZStack {
                Color(.ypWhiteUniversal)
                if let logo = carrier?.logo,
                    let url = URL(string: logo)
                {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()

                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .padding(16)

                        case .failure:
                            Image(journey.logoName)
                                .resizable()
                                .scaledToFit()
                                .padding(16)

                        @unknown default:
                            Image(journey.logoName)
                                .resizable()
                                .scaledToFit()
                                .padding(16)
                        }
                    } 
                } else {
                    Image(journey.logoName)
                        .resizable()
                        .scaledToFit()
                        .padding(16)
                }
            }
            .frame(height: 104)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            Text(carrier?.title ?? journey.carrierName)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.ypBlack)
                .padding(.vertical, 16)
            if let email = carrier?.email, !email.isEmpty {
                VStack(alignment: .leading) {
                    Text("E-mail")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.ypBlack)
                    Text(email)
                        .font(.system(size: 12))
                        .foregroundColor(.ypBlue)
                }
            }
            if let phone = carrier?.phone, !phone.isEmpty {
                VStack(alignment: .leading) {
                    Text("Телефон")
                        .font(.system(size: 17, weight: .regular))
                        .foregroundColor(.ypBlack)
                    Text(phone)
                        .font(.system(size: 12))
                        .foregroundColor(.ypBlue)
                }
            }
            //Text("\(journey)")
            Spacer()
        }
        .padding(16)
        .navigationTitle("Информация о перевозчике")
        .background(Color.ypWhite)
    }
}

#Preview {
    CarrierDetailsView(journey: MockData.journeys[0])
}
