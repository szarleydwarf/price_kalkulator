//
//  CostItem.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//

import Foundation

nonisolated struct CostItem: Sendable, Equatable {
    var name: String
    var kind: CostKind
    var value: Decimal
}
