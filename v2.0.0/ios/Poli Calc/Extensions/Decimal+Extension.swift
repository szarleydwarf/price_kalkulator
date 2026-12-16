//
//  Decimal+Extension.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//

import Foundation

nonisolated extension Decimal {
    func rounded(_ places: Int = 2, _ mode: NSDecimalNumber.RoundingMode = .plain) -> Decimal {
        var value = self, result = Decimal()
        NSDecimalRound(&result, &value, places, mode)
        return result
    }
}
