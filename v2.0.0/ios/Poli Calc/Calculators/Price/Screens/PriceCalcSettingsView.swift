//
//  PriceCalcSettingsView.swift
//  Poli Calc
//
//  Created by Rad on 23/12/2026.
//

import SwiftUI

struct PriceCalcSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(PriceSettingsKey.isAdvanced) private var isAdvanced = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("Advanced mode", isOn: $isAdvanced)
                } footer: {
                    Text("Shows margin, fees as a % of the price, price rounding and costs that include VAT.")
                }
            }
            .navigationTitle("Price calculator")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
