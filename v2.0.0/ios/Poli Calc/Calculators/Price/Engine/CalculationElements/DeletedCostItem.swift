//
//  DeletedCostItem.swift
//  Poli Calc
//
//  Created by Rad on 19/12/2026.
//

import Foundation

/// A deleted cost and where it was in the list, so it can be put back.
nonisolated struct DeletedCostItem: Equatable {
    let item: DraftCostItem
    let index: Int
}
