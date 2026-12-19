//
//  DraftCostItem.swift
//  Poli Calc
//
//  Created by Rad on 19/12/2026.
//

import Foundation

nonisolated struct DraftCostItem: Identifiable, Equatable {
    let id = UUID()
    var name: String = ""
    var value: String = ""
}
