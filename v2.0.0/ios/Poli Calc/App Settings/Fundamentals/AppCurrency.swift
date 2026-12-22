//
//  AppCurrency.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//


import Foundation

/// The currency prices are shown in. Empty = the one of the phone's region.
nonisolated struct AppCurrency: RawRepresentable, Hashable, Identifiable {
    static let automatic = AppCurrency(rawValue: "")

    let rawValue: String
    var id: String { rawValue }

    init(rawValue: String) {
        self.rawValue = rawValue
    }

    func code(in locale: Locale) -> String {
        rawValue.isEmpty ? locale.currency?.identifier ?? "EUR" : rawValue
    }

    func name(in locale: Locale) -> String {
        if rawValue.isEmpty { return String(localized: "From your region") }
        return locale.localizedString(forCurrencyCode: rawValue) ?? rawValue
    }

    /// Common currencies, by name, whose name or code contains `search`.
    static func all(in locale: Locale, matching search: String = "") -> [AppCurrency] {
        Locale.commonISOCurrencyCodes
            .map(AppCurrency.init(rawValue:))
            .filter { search.isEmpty
                || $0.rawValue.localizedStandardContains(search)
                || $0.name(in: locale).localizedStandardContains(search) }
            .sorted { $0.name(in: locale).localizedStandardCompare($1.name(in: locale)) == .orderedAscending }
    }
}