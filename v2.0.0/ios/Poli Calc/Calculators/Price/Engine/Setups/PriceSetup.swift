//
//  PriceSetup.swift
//  Poli Calc
//
//  Created by Rad on 20/12/2026.
//


import Foundation

/// A saved starting point: everything except the product cost.
nonisolated struct PriceSetup: Identifiable, Equatable, Codable {
    private(set) var id = UUID()
    let vatRate: String
    let profitPercent: String
    let items: [DraftCostItem]

    init(_ draft: PriceDraft) {
        vatRate = draft.vatRate
        profitPercent = draft.profitPercent
        items = draft.items
    }

    /// How this setup differs from `standard`. Empty when they are the same.
    func changes(from standard: PriceDraft = PriceDraft()) -> [SetupChange] {
        var changes: [SetupChange] = []
        var unmatched = standard.items

        for item in items {
            // By name, not id: every new draft gives "Transport" a new id.
            if let index = unmatched.firstIndex(where: { $0.name == item.name }) {
                let original = unmatched.remove(at: index)
                if original.value == item.value { continue }
            }
            changes.append(.set(name: item.name, value: item.value))
        }
        changes += unmatched.map { .removed(name: $0.name) }

        if profitPercent != standard.profitPercent {
            changes.append(.set(name: String(localized: "Profit %"), value: profitPercent))
        }
        if vatRate != standard.vatRate {
            changes.append(.set(name: String(localized: "VAT %"), value: vatRate))
        }
        return changes
    }
}