//
//  CurrencyPickerView.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//


import SwiftUI

struct CurrencyPickerView: View {
    @Binding var currency: AppCurrency

    @Environment(\.locale) private var locale
    @Environment(\.dismiss) private var dismiss
    @State private var search = ""

    var body: some View {
        List {
            if search.isEmpty {
                row(.automatic)
            }
            Section {
                ForEach(AppCurrency.all(in: locale, matching: search)) { row($0) }
            }
        }
        .searchable(text: $search)
        .navigationTitle("Currency")
    }

    private func row(_ choice: AppCurrency) -> some View {
        Button {
            currency = choice
            dismiss()
        } label: {
            LabeledContent {
                if choice == currency {
                    Image(systemName: "checkmark").foregroundStyle(Color.accentColor)
                }
            } label: {
                Text(choice.name(in: locale))
                Text(choice.code(in: locale)).foregroundStyle(Color.secondary)
            }
        }
        .foregroundStyle(Color.primary)
    }
}