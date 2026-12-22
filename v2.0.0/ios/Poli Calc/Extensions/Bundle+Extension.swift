//
//  Bundle+Extension.swift
//  Poli Calc
//
//  Created by Rad on 22/12/2026.
//

import Foundation

nonisolated extension Bundle {
    /// "1.0 (1)": what the user sees in the App Store, then the build.
    var version: String {
        let short = infoDictionary?["CFBundleShortVersionString"] as? String ?? "?"
        let build = infoDictionary?["CFBundleVersion"] as? String ?? "?"
        return "\(short) (\(build))"
    }
}
