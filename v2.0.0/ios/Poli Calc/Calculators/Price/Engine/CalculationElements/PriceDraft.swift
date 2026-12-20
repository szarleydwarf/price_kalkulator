//
//  PriceDraft.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//


import Foundation

/// What the user has typed so far, still as text.
nonisolated struct PriceDraft: Equatable, Codable {
    private static let storageKey = "profit.draft"

    var cost = ""
    var vatRate = "23"
    var items = [
        DraftCostItem(name: String(localized: "Transport")),
        DraftCostItem(name: String(localized: "Recycling"))
    ]
    var profitPercent = "20"
    private(set) var deletedItems: [DeletedCostItem] = []
    
    /// `deletedItems` is left out on purpose: undo is only for the current session.
    nonisolated private enum CodingKeys: String, CodingKey {
        case cost, vatRate, items, profitPercent
    }
    
    /// The typed value of one cost, found by id. Safe when that cost is already gone.
    subscript(valueOf id: DraftCostItem.ID) -> String {
        get { items.first { $0.id == id }?.value ?? "" }
        set {
            guard let index = items.firstIndex(where: { $0.id == id }) else { return }
            items[index].value = newValue
        }
    }
    
    mutating func delete(_ item: DraftCostItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        deletedItems.append(DeletedCostItem(item: items.remove(at: index), index: index))
    }
    
    /// Puts the last deleted item back where it was.
    mutating func undoDelete() {
        guard let last = deletedItems.popLast() else { return }
        items.insert(last.item, at: min(last.index, items.count))
    }
    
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
    
    /// Same product cost, everything else from the setup.
    func using(_ setup: PriceSetup) -> PriceDraft {
        PriceDraft(cost: cost, vatRate: setup.vatRate, items: setup.items, profitPercent: setup.profitPercent)
    }

    /// nil until every field can be read as a number.
    func breakdown(locale: Locale = .current) -> PriceBreakdown? {
        guard !cost.isEmpty,
              let cost = Decimal.zeroIfEmpty(cost, locale),
              let vatRate = Decimal.zeroIfEmpty(vatRate, locale),
              let profitPercent = Decimal.zeroIfEmpty(profitPercent, locale)
        else { return nil }
        
        var costItems: [CostItem] = []
        for item in items {
            guard let value = Decimal.zeroIfEmpty(item.value, locale) else { return nil }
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

    // MARK: STORAGE
    /// The draft from last time, or a fresh one if there is none or it can't be read.
    static func stored(in defaults: UserDefaults = .standard) -> PriceDraft {
        guard let data = defaults.data(forKey: storageKey),
              let draft = try? JSONDecoder().decode(PriceDraft.self, from: data)
        else { return PriceDraft() }
        return draft
    }

    func store(in defaults: UserDefaults = .standard) {
        guard let data = try? JSONEncoder().encode(self) else { return }
        defaults.set(data, forKey: Self.storageKey)
    }
}
