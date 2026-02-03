//
//  TransactionRowView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionRowView: View {
    let transaction: Transaction
    private let currencyFormatter: CurrencyFormatting

    init(
        transaction: Transaction,
        currencyFormatter: CurrencyFormatting = CurrencyFormatter.shared
    ) {
        self.transaction = transaction
        self.currencyFormatter = currencyFormatter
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
            
            AmountView(
                value: transaction.amount.value,
                sign: amountSign,
                formatter: currencyFormatter
            )
        }
        .contentShape(.rect)
        .padding(.vertical, Spacing.small)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue(accessibilityValue)
        .accessibilityHint(Text(.transactionRowOpenDetailsHint))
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
        let formatted = currencyFormatter.format(transaction.amount.value)

        return switch transaction.transactionType {
        case .debit: "\(String.localized(.transactionRowDebitPrefix)) \(formatted)"
        case .credit: "\(String.localized(.transactionRowCreditPrefix)) \(formatted)"
        }
    }
}
