//
//  PriceVectorFileTests.swift
//  Poli Calc
//
//  Created by Rad on 14/12/2026.
//

import Testing
import Foundation

struct PriceVectorFileTests {
    @Test
    func allCasesDecoded() throws {
        let file = try PriceVectorFile.load()
        #expect(file.version == 1)
        #expect(file.cases.count == 15)
        #expect(Set(file.cases.map(\.id)).count == file.cases.count, "ids must be unique")
        for v in file.cases {
            #expect((v.expected == nil) != (v.expectedError == nil), "\(v.id): needs exactly one of expected and expected error")
        }
    }
}
