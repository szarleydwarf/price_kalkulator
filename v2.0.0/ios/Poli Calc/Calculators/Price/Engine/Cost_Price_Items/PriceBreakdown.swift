//
//  Untitled.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//

import Foundation

nonisolated struct PriceBreakdown: Sendable, Equatable {
    let totalCost, netPrice, vat, grossPrice, fees, profit, marginPercent, markupPercent: Decimal
}
