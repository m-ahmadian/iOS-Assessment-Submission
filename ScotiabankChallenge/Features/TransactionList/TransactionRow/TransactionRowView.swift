//
//  TransactionRowView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionRowView: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: .spacing.medium) {
            VStack(alignment: .leading, spacing: .spacing.extraSmall) {
                Text(transaction.merchantName)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                
                if let description = transaction.description?.trimmed, !description.isBlank {
                    Text(description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            
            Spacer()
            
            AmountView(value: transaction.amount.value, sign: amountSign)
        }
        .contentShape(.rect)
        .padding(.vertical, Spacing.small)
    }
    
    private var amountSign: AmountSign {
        transaction.transactionType == .debit ? .debit : .credit
    }
}

//#Preview {
//    TransactionRowView()
//}
