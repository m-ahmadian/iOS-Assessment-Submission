//
//  AmountView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct AmountView: View {
    let value: Double
    let currency: String
    
    var body: some View {
        Text(formattedValue)
            .font(.body)
            .foregroundStyle(.primary)
    }
    
    private var formattedValue: String {
        CurrencyFormatter.shared.format(value, currencyCode: currency)
    }
}

#Preview {
    AmountView(value: 12.50, currency: "CAD")
}
