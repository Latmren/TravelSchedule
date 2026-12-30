//
//  JourneyFiltersView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 09.12.2026.
//

import SwiftUI

struct JourneyFiltersView: View {
    
    // MARK: - Properties
    
    @Binding var isPresented: Bool
    @Binding private var appliedPeriods: Set<DeparturePeriod>
    @Binding private var appliedTransfers: Bool

    @State private var selectedPeriods: Set<DeparturePeriod>
    @State private var includeTransfers: Bool
    
    // MARK: - Initialization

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
    
    // MARK: - View

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: LayoutConstants.spacing16) {
                departurePeriodSection()
                transferSection()
                Spacer()
                applyButton()
            }
            .padding(LayoutConstants.spacing16)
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
    
    // MARK: - Private Views

    private func applyButton() -> some View {
        Button {
            appliedPeriods = selectedPeriods
            appliedTransfers = includeTransfers
            isPresented = false
        } label: {
            Text("Применить")
                .foregroundStyle(.ypWhiteUniversal)
                .font(.bold17)
                .frame(maxWidth: .infinity)
                .frame(height: LayoutConstants.height60)
                .background(Color.ypBlue)
                .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding16))
        }
    }

    private func departurePeriodSection() -> some View {
        VStack(alignment: .leading, spacing: LayoutConstants.spacing16) {
            Text("Время отправления")
                .font(.bold24)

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
                    .frame(height: LayoutConstants.height60)
                }
            }
            .toggleStyle(CheckboxToggleStyle())
        }
    }

    private func transferSection() -> some View {
        VStack(alignment: .leading, spacing: LayoutConstants.spacing16) {
            Text("Показывать варианты с пересадками")
                .font(.bold24)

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
                            .font(.regular24)
                        }
                        .foregroundStyle(.ypBlack)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .frame(height: LayoutConstants.height60)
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
