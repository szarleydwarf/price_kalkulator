//
//  SettingsKey.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//


/// Every app-wide setting's storage key, in one place. `general.*` = whole app.
nonisolated enum SettingsKey {
    static let isAdvanced = "general.isAdvanced"
    static let currency = "general.currency"
    static let appearance = "general.appearance"
}