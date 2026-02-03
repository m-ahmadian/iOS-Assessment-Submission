//
//  TransactionRowView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionRowView: View {
    let transaction: Transaction

    private enum Labels {
        static let openDetailsHint: String = localize(.transactionRowOpenDetailsHint)
        static let debitPrefix: String = localize(.transactionRowDebitPrefix)
        static let creditPrefix: String = localize(.transactionRowCreditPrefix)
    }
    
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
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(accessibilityValue)
        .accessibilityHint(Labels.openDetailsHint)
    }
    
    private var amountSign: AmountSign {
        transaction.transactionType == .debit ? .debit : .credit
    }

    private var accessibilityLabel: String {
        var parts = [transaction.merchantName]

        if let description = transaction.description?.trimmed, !description.isBlank {
            parts.append(description)
        }

        return parts.joined(separator: ", ")
    }

    private var accessibilityValue: String {
        let formatted = CurrencyFormatter.shared.format(transaction.amount.value)

        return switch transaction.transactionType {
        case .debit: "\(Labels.debitPrefix) \(formatted)"
        case .credit: "\(Labels.creditPrefix) \(formatted)"
        }
    }
}
