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
        let draft = PriceDraft(cost: "100", vatRate: "23", transport: "10", recycling: "", profitPercent: "20")
        let result = try #require(draft.breakdown(locale: Locale(identifier: "pl_PL")))
        #expect(result.grossPrice == Decimal(string: "162.36"))
        #expect(result.profit == 22)
    }

    @Test func hasNoResultWithoutCost() {
        #expect(PriceDraft().breakdown() == nil)
    }
}