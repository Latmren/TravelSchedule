//
//  CarrierDetailsView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI

private enum Constants {
    static let logoHeight: CGFloat = 104
}

struct CarrierDetailsView: View {
    
    // MARK: - Properties
    
    let journey: Journey
    private var carrier: CarrierInfo? {
        MockData.carrier(for: journey.carrierCode)
    }
    
    // MARK: - View

    var body: some View {
        VStack(alignment: .leading, spacing: LayoutConstants.spacing16) {
            ZStack {
                Color.ypWhiteUniversal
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
                                .padding(LayoutConstants.spacing16)

                        case .failure:
                            Image(journey.logoName)
                                .resizable()
                                .scaledToFit()
                                .padding(LayoutConstants.spacing16)

                        @unknown default:
                            Image(journey.logoName)
                                .resizable()
                                .scaledToFit()
                                .padding(LayoutConstants.spacing16)
                        }
                    } 
                } else {
                    Image(journey.logoName)
                        .resizable()
                        .scaledToFit()
                        .padding(LayoutConstants.spacing16)
                }
            }
            .frame(height: Constants.logoHeight)
            .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding24))
            Text(carrier?.title ?? journey.carrierName)
                .font(.bold24)
                .foregroundColor(.ypBlack)
                .padding(.vertical, LayoutConstants.spacing16)
            if let email = carrier?.email, !email.isEmpty {
                VStack(alignment: .leading) {
                    Text("E-mail")
                        .font(.regular17)
                        .foregroundColor(.ypBlack)
                    Text(email)
                        .font(.regular12)
                        .foregroundColor(.ypBlue)
                }
            }
            if let phone = carrier?.phone, !phone.isEmpty {
                VStack(alignment: .leading) {
                    Text("Телефон")
                        .font(.regular17)
                        .foregroundColor(.ypBlack)
                    Text(phone)
                        .font(.regular12)
                        .foregroundColor(.ypBlue)
                }
            }

            Spacer()
        }
        .padding(LayoutConstants.spacing16)
        .navigationTitle("Информация о перевозчике")
        .background(Color.ypWhite)
    }
}

#Preview {
    CarrierDetailsView(journey: MockData.journeys[0])
}
