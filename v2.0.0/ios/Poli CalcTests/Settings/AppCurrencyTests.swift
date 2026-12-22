//
//  AppCurrencyTests.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//


import Testing
import Foundation
@testable import Poli_Calc

struct AppCurrencyTests {
    private let poland = Locale(identifier: "pl_PL")

    @Test func automaticUsesTheRegion() {
        #expect(AppCurrency.automatic.code(in: poland) == "PLN")
        #expect(AppCurrency.automatic.code(in: Locale(identifier: "en")) == "EUR")    // no region
    }

    @Test func chosenCurrencyWinsOverTheRegion() {
        #expect(AppCurrency(rawValue: "USD").code(in: poland) == "USD")
    }

    @Test func findsByCodeOrName() {
        let english = Locale(identifier: "en_GB")
        #expect(AppCurrency.all(in: english, matching: "pln").map(\.rawValue) == ["PLN"])
        #expect(AppCurrency.all(in: english, matching: "zloty").map(\.rawValue) == ["PLN"])
        #expect(AppCurrency.all(in: english).count > 100)
    }
}