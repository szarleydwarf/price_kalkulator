//
//  PriceCalculatorLabel.swift
//  Poli Calc
//
//  Created by Rad on 23/12/2026.
//

import SwiftUI

struct PriceCalculatorLabel: View {
    let icon: String
    let labelText: LocalizedStringKey
    let currencyCode: String
    let amount: String
    var amountFont: Font = .body
    
    var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Label(labelText, systemImage: icon)
            
            Spacer()
            Text(currencyCode)
                .font(.caption.bold())
                .foregroundStyle(.secondary)
            
            Text(amount)
                .font(amountFont)
                .foregroundStyle(.primary)
        }
        .accessibilityElement(children: .combine)
    }
}
