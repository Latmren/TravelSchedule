//
//  JourneyRowView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI

struct JourneyRowView: View {
    
    var journey: Journey

    var body: some View {
        let imageHeight: Double = 36
        VStack(spacing: LayoutConstants.spacing14) {
            HStack(alignment: .top, spacing: 4) {
                Image(journey.logoName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: imageHeight, height: imageHeight)
                    .padding(1)
                    .background(Color.ypWhiteUniversal)
                    .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding12))
                    .padding(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: LayoutConstants.spacing8))
                VStack(alignment: .leading, spacing: 2) {
                    Text(journey.carrierName)
                        .font(.regular17)
                        .foregroundColor(.ypBlackUniversal)
                    if journey.hasTransfers {
                        Text("С пересадкой в Костроме")
                            .font(.regular12)
                            .foregroundStyle(.ypRed)

                    }
                }.frame(minHeight: imageHeight + 2, alignment: .leading)
                Spacer()
                Text(
                    journey.departure.formatted(
                        .dateTime.day().month(.wide)
                    )
                ).font(.regular12)
                    .foregroundColor(.ypBlackUniversal)
            }
            HStack {
                Text(
                    journey.departure.formatted(
                        .dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits)
                    )
                ).font(.regular17)
                    .foregroundColor(.ypBlackUniversal)
                Rectangle()
                    .fill(Color.ypGray)
                    .frame(height: 1)
                Text(
                    Duration.seconds(journey.duration)
                        .formatted(
                            .units(
                                allowed: [.hours, .minutes],
                                width: .wide
                            )
                        )
                ).font(.regular12)
                    .foregroundColor(.ypBlackUniversal)
                Rectangle()
                    .fill(Color.ypGray)
                    .frame(height: 1)
                Text(
                    journey.arrival.formatted(
                        .dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits)
                    )
                ).font(.regular17)
                    .foregroundColor(.ypBlackUniversal)

            }
        }
        .padding(LayoutConstants.spacing14)
        .background(Color.ypLightGray)
        .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding24))
    }
}

#Preview {
    JourneyRowView(journey: MockData.journeys[1])
}
