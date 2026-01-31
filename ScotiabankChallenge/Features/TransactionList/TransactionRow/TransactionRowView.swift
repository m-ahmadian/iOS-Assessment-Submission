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
        // TODO: Add spacing to public enum
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.merchantName)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineLimit(2)
                
                // TODO: Add empty string extensio
                if let description = transaction.description, !description.isEmpty {
                    Text(description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            
            // Replace with infinity
            Spacer()
            
            AmountView(value: transaction.amount.value, currency: transaction.amount.currency)
        }
        .contentShape(.rect)
        .padding(.vertical, 8)
    }
}

//#Preview {
//    TransactionRowView()
//}
