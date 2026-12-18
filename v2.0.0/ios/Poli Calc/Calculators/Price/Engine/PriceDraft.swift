//
//  PriceDraft.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//


import Foundation

/// What the user has typed so far, still as text.
nonisolated struct PriceDraft: Equatable {
    var cost = ""
    var vatRate = "23"
    var transport = ""
    var recycling = ""
    var profitPercent = "20"

    /// nil until every field can be read as a number.
    func breakdown(locale: Locale = .current) -> PriceBreakdown? {
        func number(_ text: String) -> Decimal? {
            text.isEmpty ? 0 : Decimal(userInput: text, locale: locale)
        }
        guard !cost.isEmpty,
              let cost = number(cost),
              let vatRate = number(vatRate),
              let transport = number(transport),
              let recycling = number(recycling),
              let profitPercent = number(profitPercent)
        else { return nil }

        let input = PriceInput(
            cost: cost, costIncludesVAT: false, vatRate: vatRate,
            profitMode: .markup, profitPercent: profitPercent,
            items: [
                CostItem(name: "Transport", kind: .fixed, value: transport),
                CostItem(name: "Recycling", kind: .fixed, value: recycling)
            ],
            rounding: .none)
        return try? input.breakdown()
    }
}