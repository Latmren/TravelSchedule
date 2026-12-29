//
//  JourneyFiltersView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI

struct JourneyFiltersView: View {
    @Binding var isPresented: Bool
    @Binding private var appliedPeriods: Set<DeparturePeriod>
    @Binding private var appliedTransfers: Bool

    @State private var selectedPeriods: Set<DeparturePeriod>
    @State private var includeTransfers: Bool

    init(
        isPresented: Binding<Bool>,
        selectedPeriods: Binding<Set<DeparturePeriod>>,
        includeTransfers: Binding<Bool>
    ) {
        _isPresented = isPresented
        _appliedPeriods = selectedPeriods
        _appliedTransfers = includeTransfers

        _selectedPeriods = State(
            initialValue: selectedPeriods.wrappedValue
        )
        _includeTransfers = State(
            initialValue: includeTransfers.wrappedValue
        )
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                departurePeriodSection()
                transferSection()
                Spacer()
                applyButton()
            }
            .padding(16)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        isPresented = false
                    } label: {
                        Image(systemName: SystemIcon.back.rawValue)
                            .foregroundStyle(.primary)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.ypWhite)
        }
    }

    private func applyButton() -> some View {
        Button {
            appliedPeriods = selectedPeriods
            appliedTransfers = includeTransfers
            isPresented = false
        } label: {
            Text("Применить")
                .foregroundStyle(.ypWhiteUniversal)
                .font(.system(size: 17, weight: .bold))
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(Color.ypBlue)
                .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }

    private func departurePeriodSection() -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Время отправления")
                .font(.system(size: 24, weight: .bold))

            VStack {
                ForEach(DeparturePeriod.allCases, id: \.self) { period in
                    Toggle(
                        period.rawValue,
                        isOn: Binding(
                            get: {
                                selectedPeriods.contains(period)
                            },
                            set: { isSelected in
                                if isSelected {
                                    selectedPeriods.insert(period)
                                } else {
                                    selectedPeriods.remove(period)
                                }
                            }
                        )
                    )
                    .frame(height: 60)
                }
            }
            .toggleStyle(CheckboxToggleStyle())
        }
    }

    private func transferSection() -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Показывать варианты с пересадками")
                .font(.system(size: 24, weight: .bold))

            VStack {
                ForEach([true, false], id: \.self) { option in
                    Button {
                        includeTransfers = option
                    } label: {
                        HStack {
                            Text(option ? "Да" : "Нет")

                            Spacer()

                            Image(
                                systemName: includeTransfers == option
                                    ? SystemIcon.radioSelected.rawValue
                                    : SystemIcon.radioUnselected.rawValue
                            )
                            .font(.system(size: 24))
                        }
                        .foregroundStyle(.ypBlack)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .frame(height: 60)
                }
            }
        }
    }
}

#Preview {
    JourneyFiltersView(
        isPresented: .constant(true),
        selectedPeriods: .constant([]),
        includeTransfers: .constant(true)
    )
}
