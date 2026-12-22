//
//  GeneralSettingsView.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//


import SwiftUI

struct GeneralSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale

    @AppStorage(SettingsKey.isAdvanced) private var isAdvanced = false
    @AppStorage(SettingsKey.currency) private var currency = AppCurrency.automatic
    @AppStorage(SettingsKey.appearance) private var appearance = Appearance.system

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("Advanced mode", isOn: $isAdvanced)
                } footer: {
                    Text("Shows margin, fees as a % of the price, price rounding and costs that include VAT.")
                }
                Section {
                    NavigationLink {
                        CurrencyPickerView(currency: $currency)
                    } label: {
                        LabeledContent("Currency", value: currency.code(in: locale))
                    }
                    Picker("Appearance", selection: $appearance) {
                        ForEach(Appearance.allCases) { Text($0.title) }
                    }
                }
                Section {
                    LabeledContent("Version", value: Bundle.main.version)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    GeneralSettingsView()
}