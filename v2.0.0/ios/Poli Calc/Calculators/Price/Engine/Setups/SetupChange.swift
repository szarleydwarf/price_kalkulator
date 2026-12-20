//
//  SetupChange.swift
//  Poli Calc
//
//  Created by Rad on 20/12/2026.
//

import Foundation

/// One difference between a saved setup and the app's standard one.
nonisolated enum SetupChange: Hashable {
    case set(name: String, value: String)      // added, or given another value
    case removed(name: String)
}
