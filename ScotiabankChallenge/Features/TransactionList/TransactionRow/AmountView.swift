//
//  AmountView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

enum AmountSign {
    case none
    case debit
    case credit
}

struct AmountView: View {
    let value: Double
    let sign: AmountSign
    private let formatter: CurrencyFormatting

    init(
        value: Double,
        sign: AmountSign,
        formatter: CurrencyFormatting = CurrencyFormatter.shared
    ) {
        self.value = value
        self.sign = sign
        self.formatter = formatter
    }
    
    var body: some View {
        Text(displayText)
            .font(.body)
            .monospacedDigit()
            .foregroundStyle(.primary)
    }
    
    private var displayText: String {
        let formatted = formatter.format(value)
        
        return switch sign {
        case .none, .credit: formatted
        case .debit: "-" + formatted
        }
    }
}
