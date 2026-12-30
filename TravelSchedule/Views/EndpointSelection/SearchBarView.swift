//
//  SearchBarView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct SearchBarView: View {
    
    // MARK: - Properties
    
    @Binding var searchText: String
    @FocusState private var isSearching: Bool
    @Environment(\.colorScheme) private var colorScheme
    
    var placeholder = "Введите запрос"
    
    // MARK: - View

    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 0) {
                Image(systemName: SystemIcon.search.rawValue)
                    .resizable()
                    .frame(width: 17, height: 17)
                    .foregroundColor(colorScheme == .dark ? Color.ypGray : Color.ypBlackUniversal)

                TextField(placeholder, text: $searchText)
                    .focused($isSearching)
                    .font(.regular17)
                    .padding(.leading, LayoutConstants.spacing8)
                    .autocorrectionDisabled(true)
                    .autocapitalization(.none)

                if isSearching && !searchText.isEmpty {
                    Button(
                        action: { searchText = "" },
                        label: {
                            Image(systemName: SystemIcon.clearSearch.rawValue)
                                .foregroundColor(colorScheme == .dark ? Color.ypGray : Color.ypBlackUniversal)
                        }
                    )

                }
            }
            .padding(.horizontal, LayoutConstants.spacing10)
            .frame(height: 37)
            .background(Color.ypSearchBar)
            .clipShape(RoundedRectangle(cornerRadius: LayoutConstants.rounding10))

            if isSearching {
                Button("Отмена") {
                    searchText = ""
                    isSearching = false
                }
                .foregroundStyle(.blue)
                .padding(.leading, LayoutConstants.spacing14)
            }
        }
        .padding(.horizontal, LayoutConstants.spacing16)
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}
