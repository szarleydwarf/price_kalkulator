//
//  Decimal+Extension.swift
//  Poli Calc
//
//  Created by Rad on 16/12/2026.
//

import Foundation

nonisolated extension Decimal {
   
    /// Reads a number typed by a person: "12,5", "12.5", "1 234,50". Returns nil if it isn't one.
    init?(userInput text: String, locale: Locale = .current) {
        let typed = text.filter { !$0.isWhitespace }
        let separators = typed.filter { $0 == "," || $0 == "." }
        var whole = typed
        var fraction = ""

        if let last = separators.last, let index = typed.lastIndex(of: last) {
            let after = String(typed[typed.index(after: index)...])
            let isRepeated = separators.filter { $0 == last }.count > 1
            let isMixed = Set(separators).count > 1
            if isRepeated && isMixed { return nil }                    // "1,2.3,4"

            let looksLikeThousands = String(last) == locale.groupingSeparator
                && after.count == 3 && separators.count == 1
            if !isRepeated && !looksLikeThousands {
                whole = String(typed[..<index])
                fraction = after
            }
            whole.removeAll { $0 == "," || $0 == "." }
        }

        let digits = whole + fraction
        guard !digits.isEmpty, digits.allSatisfy({ ("0"..."9").contains($0) }) else { return nil }
        self.init(string: "\(whole.isEmpty ? "0" : whole).\(fraction.isEmpty ? "0" : fraction)",
                  locale: Locale(identifier: "en_US_POSIX"))
    }
    
    static func number(_ text: String, _ locale: Locale = .current) -> Decimal? {
        text.isEmpty ? 0 : Decimal(userInput: text, locale: locale)
    }
    
    func rounded(_ places: Int = 2, _ mode: NSDecimalNumber.RoundingMode = .plain) -> Decimal {
        var value = self, result = Decimal()
        NSDecimalRound(&result, &value, places, mode)
        return result
    }
 
}
