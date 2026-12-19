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
    var items = [
        DraftCostItem(name: String(localized: "Transport")),
        DraftCostItem(name: String(localized: "Recycling"))
    ]
    var profitPercent = "20"
    
    mutating func save(_ item: DraftCostItem) {
        var item = item
        item.name = item.name.trimmingCharacters(in: .whitespaces)
        guard !item.name.isEmpty else { return }
        
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = item
        } else {
            items.append(item)
        }
    }

    /// nil until every field can be read as a number.
    func breakdown(locale: Locale = .current) -> PriceBreakdown? {
        guard !cost.isEmpty,
              let cost = Decimal.number(cost, locale),
              let vatRate = Decimal.number(vatRate, locale),
              let profitPercent = Decimal.number(profitPercent, locale)
        else { return nil }
        
        var costItems: [CostItem] = []
        for item in items {
            guard let value = Decimal.number(item.value) else { return nil }
            costItems.append(CostItem(name: item.name, kind: .fixed, value: value))
        }

        let input = PriceInput(
            cost: cost,
            costIncludesVAT: false,
            vatRate: vatRate,
            profitMode: .markup,
            profitPercent: profitPercent,
            items: costItems,
            rounding: .none
        )
        return try? input.breakdown()
    }
}
