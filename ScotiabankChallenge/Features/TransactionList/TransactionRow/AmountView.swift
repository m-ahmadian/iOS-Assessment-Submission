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
    
    var body: some View {
        Text(displayText)
            .font(.body)
            .monospacedDigit()
            .foregroundStyle(.primary)
    }
    
    private var displayText: String {
        let formatted = CurrencyFormatter.shared.format(value)
        
        return switch sign {
        case .none, .credit: formatted
        case .debit: "-" + formatted
        }
    }
}

#Preview {
    AmountView(value: 12.50, sign: .none)
}
