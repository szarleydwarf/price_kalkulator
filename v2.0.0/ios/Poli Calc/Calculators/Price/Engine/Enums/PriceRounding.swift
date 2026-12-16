//
//  PriceRounding.swift
//  Poli Calc
//
//  Created by Rad on 14/12/2026.
//

import Foundation

nonisolated enum PriceRounding: String, Codable, Sendable {
    case none, to99, to10, to100
    
    func apply(to gross: Decimal) -> Decimal {
        let exact = gross.rounded()
        switch self {
        case .none:  return exact
        case .to99:
            let price = gross.rounded(0, .up) - 0.01
            return price < exact ? price + 1 : price
        case .to10:  return (gross / 10).rounded(0, .up) * 10
        case .to100: return (gross / 100).rounded(0, .up) * 100
        }
    }
}
