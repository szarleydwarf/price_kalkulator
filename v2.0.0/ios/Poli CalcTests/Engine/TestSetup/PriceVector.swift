//
//  PriceVector.swift
//  Poli Calc
//
//  Created by Rad on 14/12/2026.
//

import Foundation
@testable import Poli_Calc
import Testing

struct PriceVector: Decodable {
    let id: String
    let description: String
    let input: Input
    let expected: Expected?
    let expectedError: String?
    
    struct Input: Decodable {
        let cost: String
        let costIncludesVAT: Bool
        let vatRate: String
        let profit: Profit
        let items: [ Item ]
        let rounding: PriceRounding
    }
    
    struct Profit: Decodable {
        let mode: ProfitMode
        let percent: String
    }
    
    struct Item: Decodable {
        let name: String
        let kind: CostKind
        let value: String
    }
    
    struct Expected: Decodable {
        let totalCost: String
        let netPrice: String
        let vat: String
        let grossPrice: String
        let fees: String
        let profit: String
        let marginPercent: String
        let markupPercent: String
    }
}

extension PriceVector.Input {
    func priceInput() throws -> PriceInput {
        PriceInput(
            cost: try decimal(cost), costIncludesVAT: costIncludesVAT,
            vatRate: try decimal(vatRate),
            profitMode: profit.mode, profitPercent: try decimal(profit.percent),
            items: try items.map { CostItem(name: $0.name, kind: $0.kind, value: try decimal($0.value)) },
            rounding: rounding)
    }
    private func decimal(_ text: String) throws -> Decimal {
        guard let value = Decimal(string: text, locale: Locale(identifier: "en_US_POSIX"))
        else { throw CocoaError(.formatting) }
        return value
    }
}

extension PriceVector: CustomTestStringConvertible {
    var testDescription: String { id }
}
