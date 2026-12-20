//
//  PriceVectorFile.swift
//  Poli Calc
//
//  Created by Rad on 14/12/2026.
//

import Foundation
@testable import Poli_Calc

struct PriceVectorFile: Decodable {
    let version: Int
    let cases: [PriceVector]
    
    static func load() throws -> PriceVectorFile {
        guard let url = Bundle(for: BundleToken.self)
            .url(forResource: "price_calc_vectors", withExtension: "json")
                else { throw CocoaError(.fileNoSuchFile) }
        return try JSONDecoder().decode(Self.self, from: Data(contentsOf: url))
    }
}

private final class BundleToken {}
