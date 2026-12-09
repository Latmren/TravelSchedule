//
//  SearchBarView.swift
//  TravelSchedule
//
//  Created by Dmitry Zherebyatnikov on 07.12.2026.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String
    @FocusState private var isSearching: Bool
    @Environment(\.colorScheme) private var colorScheme
    
    var placeholder = "Введите запрос"

    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 0) {
                Image(systemName: SystemIcon.search.rawValue)
                    .resizable()
                    .frame(width: 17, height: 17)
                    .foregroundColor(colorScheme == .dark ? Color.ypGray : Color.ypBlackUniversal)

                TextField(placeholder, text: $searchText)
                    .focused($isSearching)
                    .font(.system(size: 17))
                    .padding(.leading, 8)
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
            .padding(.horizontal, 10)
            .frame(height: 37)
            .background(Color.ypSearchBar)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            if isSearching {
                Button("Отмена") {
                    searchText = ""
                    isSearching = false
                }
                .foregroundStyle(.blue)
                .padding(.leading, 14)
            }
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}
