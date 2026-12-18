//
//  PriceCalculatorView.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//


import SwiftUI

struct PriceCalculatorView: View {
    @State private var draft = PriceDraft()
    @FocusState private var isTyping: Bool
    @Environment(\.locale) private var locale

    var body: some View {
        let result = draft.breakdown(locale: locale)

        Form {
            Section {
                LabeledContent("Selling price") {
                    Text(money(result?.grossPrice))
                        .font(.title.bold())
                        .foregroundStyle(.primary)
                }
                LabeledContent("You earn", value: money(result?.profit))
            }
            Section("Your costs") {
                field("Cost", text: $draft.cost)
                field("Transport", text: $draft.transport)
                field("Recycling", text: $draft.recycling)
            }
            Section("Added on top") {
                field("Profit %", text: $draft.profitPercent)
                field("VAT %", text: $draft.vatRate)
            }
        }
        .navigationTitle("Price")
        .scrollDismissesKeyboard(.interactively)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { isTyping = false }
            }
        }
    }

    private func field(_ title: LocalizedStringKey, text: Binding<String>) -> some View {
        LabeledContent(title) {
            TextField(title, text: text, prompt: Text(verbatim: "0"))
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .focused($isTyping)
        }
    }

    private func money(_ value: Decimal?) -> String {
        guard let value else { return "–" }
        return value.formatted(.currency(code: locale.currency?.identifier ?? "EUR").locale(locale))
    }
}

#Preview {
    NavigationStack { PriceCalculatorView() }
}