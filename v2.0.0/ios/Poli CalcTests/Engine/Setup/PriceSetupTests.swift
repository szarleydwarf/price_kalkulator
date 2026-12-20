//
//  PriceSetupTests.swift
//  Poli Calc
//
//  Created by Rad on 20/12/2026.
//


import Testing
import Foundation
@testable import Poli_Calc

struct PriceSetupTests {
    private let standard = PriceDraft(vatRate: "23",
                                      items: [DraftCostItem(name: "Transport"), DraftCostItem(name: "Recycling")],
                                      profitPercent: "20")
    private let shop = PriceDraft(cost: "100", vatRate: "8",
                                  items: [DraftCostItem(name: "Transport", value: "7"),
                                          DraftCostItem(name: "Box", value: "2")],
                                  profitPercent: "20")

    @Test func showsWhatIsDifferent() {
        #expect(PriceSetup(shop).changes(from: standard) == [
            .set(name: "Transport", value: "7"),
            .set(name: "Box", value: "2"),
            .removed(name: "Recycling"),
            .set(name: "VAT %", value: "8")
        ])
        #expect(PriceSetup(standard).changes(from: standard).isEmpty)
    }

    @Test func usingASetupKeepsTheCost() {
        let result = PriceDraft(cost: "50").using(PriceSetup(shop))
        #expect(result.cost == "50")
        #expect(result.items == shop.items)
        #expect(result.vatRate == "8")
    }

    @Test func keepsAtMostThreeDifferentSetups() {
        var list = PriceSetupList()
        for vat in ["23", "5", "5", "8", "7", "0"] { list.add(PriceDraft(vatRate: vat)) }
        #expect(list.setups.map(\.vatRate) == ["5", "8", "7"])          // 23 is the standard setup
        #expect(list.setups.map(list.number(of:)) == [1, 2, 3])

        list.delete(list.setups[0])
        #expect(list.canAdd(PriceDraft(vatRate: "0")))
    }

    @Test func remembersSetups() throws {
        let suite = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }

        var list = PriceSetupList()
        list.add(shop)
        list.store(in: defaults)
        #expect(PriceSetupList.stored(in: defaults) == list)
    }
}
