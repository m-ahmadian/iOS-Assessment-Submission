//
//  TransactionDetailView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionDetailView: View {
    let transaction: Transaction
    @Environment(\.dismiss) private var dismiss
    
    private var isCredit: Bool { transaction.transactionType == .credit }
    private var debigImageColor: Color { isCredit ? Color.Transaction.credit : Color.Transaction.debit }
    
    // TODO: Improve naming
    private enum Constants {
        static let transactinImageSize: CGFloat = 44
        // Improve image
        static let transactionImageName = "success-icon"
        static let creditTransactionText = "Credit transaction"
        static let debitTransactionText = "Debit transaction"
        static let closeButtonTitle = "Close"
        static let navigationTitle = "Transaction Details"
        static let toolTipCollapsedText = "Transactions are processed Monday to Friday (excluding holidays)."
        static let toolTipExpandedText = "Transactions made before 8:30 pm ET Monday to Friday (excluding holidays) will show up in your account the same day."
    }
    
    // TODO: Refactor UI to its own component
    var body: some View {
        NavigationStack {
            ScrollView {
                // TODO: Unify
                VStack(spacing: .spacing.large) {
                    VStack(spacing: .spacing.medium) {
                        Image(Constants.transactionImageName)
                            .renderingMode(.template)
                            .font(.system(size: Constants.transactinImageSize))
                            .foregroundStyle(debigImageColor)
                        
                        Text(isCredit ? Constants.creditTransactionText : Constants.debitTransactionText)
                            .font(.title3.weight(.medium))
                            .padding(.top, .spacing.extraSmall)
                    }
                    .padding(.top, .spacing.extraSmall)
                    
                    detailsCard
                    
                    ToolTipView(
                        collapsedText: Constants.toolTipCollapsedText,
                        expandedText: Constants.toolTipExpandedText
                    )
                    
                    Button {
                        dismiss()
                    } label: {
                        Text(Constants.closeButtonTitle)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, .spacing.large)
                            .background(Color.brandRed.opacity(0.9))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.large, style: .continuous))
                    }
                    .padding(.spacing.large)
                }
                .padding(.horizontal, .spacing.large)
                .navigationTitle(Constants.navigationTitle)
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
    
    // MARK: - Views
    private var detailsCard: some View {
        VStack(alignment: .leading, spacing: .spacing.medium) {
            VStack(alignment: .leading, spacing: .spacing.large) {
                VStack(alignment: .leading, spacing: .spacing.small) {
                    Text("From")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    HStack(spacing: .spacing.extraSmall) {
                        Text(transaction.fromAccount)
                            .font(.body)
                            .foregroundStyle(.primary)
                        
                        
                        Text(String(format: "(%@)", transaction.fromCardNumber.last4Char))
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                }
                
                Divider()
                
                VStack(alignment: .leading, spacing: .spacing.small) {
                    Text("Amount")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    
                    AmountView(value: transaction.amount.value, currency: transaction.amount.currency)
                        .font(.title3.weight(.semibold))
                }
            }
            .padding(.spacing.medium)
            .background(Color(.systemBackground))
            // TODO: See if this is necessary
//            .clipShape(RoundedRectangle(cornerRadius: Radius.extraLarge, style: .continuous))
//            .overlay(
//                RoundedRectangle(cornerRadius: Radius.extraLarge, style: .continuous)
//                    .stroke(Color(.separator), lineWidth: 1)
//            )
        }
    }
}

//#Preview {
//    TransactionDetailView()
//}
