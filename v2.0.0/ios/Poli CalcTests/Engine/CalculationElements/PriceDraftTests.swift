//
//  PriceDraftTests.swift
//  Poli Calc
//
//  Created by Rad on 18/12/2026.
//


import Testing
import Foundation
@testable import Poli_Calc

struct PriceDraftTests {
    @Test(arguments: [
        ("12,5", "en_GB", "12.5"), ("12.5", "en_GB", "12.5"), ("1,234.50", "en_GB", "1234.5"), ("1,234", "en_GB", "1234"),
        ("12,5", "pl_PL", "12.5"), ("12.5", "pl_PL", "12.5"), ("1 234,50", "pl_PL", "1234.5"), ("1,234", "pl_PL", "1.234"),
        ("12,5", "de_DE", "12.5"), ("1.234,50", "de_DE", "1234.5"), ("1.234.567", "de_DE", "1234567"),
        ("12,", "pl_PL", "12"), (",5", "pl_PL", "0.5")
    ])
    func readsNumber(text: String, locale: String, expected: String) {
        #expect(Decimal(userInput: text, locale: Locale(identifier: locale)) == Decimal(string: expected))
    }

    @Test(arguments: ["", ",", "abc", "12a", "-5", "1,2.3,4"])
    func rejectsGarbage(text: String) {
        #expect(Decimal(userInput: text, locale: Locale(identifier: "en_GB")) == nil)
    }

    @Test func calculatesFromText() throws {
        let draft = PriceDraft(cost: "100", vatRate: "23",
                               items: [DraftCostItem(name: "Transport", value: "7,50"),
                                       DraftCostItem(name: "Packaging", value: "2,50"),
                                       DraftCostItem(name: "Not filled in yet")],
                               profitPercent: "20")
        let result = try #require(draft.breakdown(locale: Locale(identifier: "pl_PL")))
        #expect(result.grossPrice == Decimal(string: "162.36"))
        #expect(result.profit == 22)
    }

    @Test func hasNoResultWhenAnItemIsNotANumber() {
        let draft = PriceDraft(cost: "100", items: [DraftCostItem(name: "Transport", value: "abc")])
        #expect(draft.breakdown() == nil)
    }

    @Test func savesNewAndRenamedItems() {
        var draft = PriceDraft(items: [])
        var item = DraftCostItem(name: " Packaging ", value: "5")
        draft.save(item)
        #expect(draft.items.map(\.name) == ["Packaging"])

        item.name = "Box"
        draft.save(item)
        #expect(draft.items.map(\.name) == ["Box"])
        #expect(draft.items.map(\.value) == ["5"])

        item.name = "  "
        draft.save(item)
        #expect(draft.items.map(\.name) == ["Box"])
    }

    @Test func hasNoResultWithoutCost() {
        #expect(PriceDraft().breakdown() == nil)
    }
    
    @Test(arguments: [("en_GB", "1334"), ("pl_PL", "101.23")])
    func readsItemsInTheGivenRegion(locale: String, totalCost: String) throws {
        let draft = PriceDraft(cost: "100", items: [DraftCostItem(name: "Transport", value: "1,234")])
        let result = try #require(draft.breakdown(locale: Locale(identifier: locale)))
        #expect(result.totalCost == Decimal(string: totalCost))
    }
    
    @Test func undoPutsDeletedItemsBackInOrder() {
        let items = ["Transport", "Recycling", "Packaging"].map { DraftCostItem(name: $0, value: "5") }
        var draft = PriceDraft(items: items)

        draft.delete(items[0])
        draft.delete(items[1])
        #expect(draft.items == [items[2]])

        draft.undoDelete()
        #expect(draft.items == [items[1], items[2]])
        draft.undoDelete()
        #expect(draft.items == items)

        draft.undoDelete()                  // nothing left to undo
        #expect(draft.items == items)
    }

    @Test func undoStillWorksWhenTheListGotShorter() {
        let items = ["Transport", "Recycling"].map { DraftCostItem(name: $0) }
        var draft = PriceDraft(items: items)
        draft.delete(items[1])
        draft.items = []
        draft.undoDelete()
        #expect(draft.items == [items[1]])
    }
    
    private func withDefaults(_ test: (UserDefaults) throws -> Void) throws {
        let name = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: name))
        defer { defaults.removePersistentDomain(forName: name) }
        try test(defaults)
    }

    @Test func remembersWhatWasTyped() throws {
        try withDefaults { defaults in
            let draft = PriceDraft(cost: "12,5", vatRate: "8",
                                   items: [DraftCostItem(name: "Box", value: "3")],
                                   profitPercent: "35")
            draft.store(in: defaults)
            #expect(PriceDraft.stored(in: defaults) == draft)      // ids included
        }
    }

    @Test func forgetsDeletedItems() throws {
        try withDefaults { defaults in
            let items = ["Transport", "Box"].map { DraftCostItem(name: $0) }
            var draft = PriceDraft(items: items)
            draft.delete(items[0])
            draft.store(in: defaults)

            let stored = PriceDraft.stored(in: defaults)
            #expect(stored.items == [items[1]])
            #expect(stored.deletedItems.isEmpty)
        }
    }

    @Test func startsFreshWhenNothingReadableIsStored() throws {
        try withDefaults { defaults in
            #expect(PriceDraft.stored(in: defaults).vatRate == "23")
            defaults.set(Data("broken".utf8), forKey: "profit.draft")
            #expect(PriceDraft.stored(in: defaults).vatRate == "23")
        }
    }
    
    @Test func typingIntoARemovedCostDoesNothing() {
        let items = ["Transport", "Box"].map { DraftCostItem(name: $0, value: "5") }
        var draft = PriceDraft(items: items)
        draft[valueOf: items[0].id] = "7"
        #expect(draft.items.map(\.value) == ["7", "5"])

        draft.delete(items[1])
        draft[valueOf: items[1].id] = "9"
        #expect(draft[valueOf: items[1].id] == "")
        #expect(draft.items.map(\.value) == ["7"])
    }
}
