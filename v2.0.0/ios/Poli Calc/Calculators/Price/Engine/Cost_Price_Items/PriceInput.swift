//
//  PriceInput.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//

import Foundation

nonisolated struct PriceInput: Sendable, Equatable {
    var cost: Decimal
    var costIncludesVAT: Bool
    var vatRate: Decimal        // 23 => 23%
    var profitMode: ProfitMode
    var profitPercent: Decimal
    var items: [CostItem]
    var rounding: PriceRounding

    func breakdown() throws -> PriceBreakdown {
        let vat = vatRate / 100
        let netCost = costIncludesVAT ? cost / (1 + vat) : cost
        let totalCost = netCost
            + sum(of: .fixed)
            + sum(of: .percentOfCost) / 100 * netCost
        let feeRate = sum(of: .percentOfPrice) / 100
        let p = profitPercent / 100

        let (top, bottom): (Decimal, Decimal) = switch profitMode {
            case .markup: (totalCost * (1 + p), 1 - feeRate * (1 + vat))
            case .margin: (totalCost,           1 - p - feeRate * (1 + vat))
        }
        guard bottom > 0 else { throw PriceCalculationError.marginAndFeesTooHigh }

        let gross = rounding.apply(to: top / bottom * (1 + vat))
        let net = (gross / (1 + vat)).rounded()
        let fees = (feeRate * gross).rounded()
        let profit = net - totalCost.rounded() - fees

        return PriceBreakdown(
            totalCost: totalCost.rounded(), netPrice: net, vat: gross - net,
            grossPrice: gross, fees: fees, profit: profit,
            marginPercent: net == 0 ? 0 : (profit / net * 100).rounded(),
            markupPercent: totalCost == 0 ? 0 : (profit / totalCost * 100).rounded())
    }

    private func sum(of kind: CostKind) -> Decimal {
        items.filter { $0.kind == kind }.reduce(0) { $0 + $1.value }
    }
}
