//
//  PriceBreakdownTests.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//


import Testing
import Foundation
@testable import Poli_Calc

struct PriceBreakdownTests {
    @Test(arguments: try PriceVectorFile.load().cases)
    func matchesVector(_ vector: PriceVector) throws {
        let input = try vector.input.priceInput()

        if let error = vector.expectedError {
            #expect(error == "marginAndFeesTooHigh")
            #expect(throws: PriceCalculationError.marginAndFeesTooHigh) { try input.breakdown() }
            return
        }
        let e = try #require(vector.expected)
        let b = try input.breakdown()
        #expect(b.totalCost     == Decimal(string: e.totalCost))
        #expect(b.netPrice      == Decimal(string: e.netPrice))
        #expect(b.vat           == Decimal(string: e.vat))
        #expect(b.grossPrice    == Decimal(string: e.grossPrice))
        #expect(b.fees          == Decimal(string: e.fees))
        #expect(b.profit        == Decimal(string: e.profit))
        #expect(b.marginPercent == Decimal(string: e.marginPercent))
        #expect(b.markupPercent == Decimal(string: e.markupPercent))
    }
}