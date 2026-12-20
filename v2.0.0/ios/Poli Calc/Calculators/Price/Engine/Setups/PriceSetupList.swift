//
//  PriceSetupList.swift
//  Poli Calc
//
//  Created by Rad on 20/12/2026.
//


import Foundation

/// The user's saved setups, at most `limit`.
nonisolated struct PriceSetupList: Equatable, Codable {
    static let limit = 3
    private static let storageKey = "profit.setups"

    private(set) var setups: [PriceSetup] = []

    func number(of setup: PriceSetup) -> Int {
        (setups.firstIndex { $0.id == setup.id } ?? 0) + 1
    }
    
    /// false when the list is full, or the setup is the standard one or already saved.
    func canAdd(_ draft: PriceDraft) -> Bool {
        setups.count < Self.limit
            && !PriceSetup(draft).changes().isEmpty
            && !setups.contains { $0.changes(from: draft).isEmpty }
    }

    mutating func add(_ draft: PriceDraft) {
        guard canAdd(draft) else { return }
        setups.append(PriceSetup(draft))
    }

    mutating func delete(_ setup: PriceSetup) {
        setups.removeAll { $0.id == setup.id }
    }

    // MARK: STORAGE
    static func stored(in defaults: UserDefaults = .standard) -> PriceSetupList {
        guard let data = defaults.data(forKey: storageKey),
              let list = try? JSONDecoder().decode(PriceSetupList.self, from: data)
        else { return PriceSetupList() }
        return list
    }

    func store(in defaults: UserDefaults = .standard) {
        guard let data = try? JSONEncoder().encode(self) else { return }
        defaults.set(data, forKey: Self.storageKey)
    }
}
