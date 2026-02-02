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
    
    // TODO: Improve naming
    private enum Constants {
        static let transactinImageSize: CGFloat = 44
        // Improve image
        static let transactionImageName = "success-icon"
        static let closeButtonTitle = "Close"
        static let navigationTitle = "Transaction Details"
        static let toolTipCollapsedText = "Transactions are processed Monday to Friday (excluding holidays)."
        static let toolTipExpandedText = "Transactions made before 8:30 pm ET Monday to Friday (excluding holidays) will show up in your account the same day."
    }
    
    var body: some View {
        // TODO: Check if scroll view is necessary
        ScrollView {
            VStack(spacing: .spacing.large) {
                header
                detailsCard
                ToolTipView(
                    collapsedText: Constants.toolTipCollapsedText,
                    expandedText: Constants.toolTipExpandedText
                )
            }
            .padding(.spacing.large)
        }
        .navigationTitle(Constants.navigationTitle)
        .brandedNavigationBar()
        .safeAreaInset(edge: .bottom) {
            closeButton
        }
    }
    
    // MARK: - Views
    private var header: some View {
        VStack(spacing: .spacing.medium) {
            Image(Constants.transactionImageName)
                .renderingMode(.template)
                .font(.system(size: Constants.transactinImageSize))
                .foregroundStyle(transaction.transactionType.headerTintColor)
            
            Text(transaction.transactionType.headerTitle)
                .font(.title3.weight(.medium))
                .padding(.top, .spacing.extraSmall)
        }
        .padding(.top, .spacing.extraSmall)
    }
    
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
        }
    }
    
    private var closeButton: some View {
        PrimaryButton(title: Constants.closeButtonTitle) { dismiss() }
            .padding(.spacing.large)
    }
}

private extension TransactionType {
    var headerTitle: String {
        switch self {
        case .debit: "Debit transaction"
        case .credit: "Credit transaction"
        }
    }
    
    var headerTintColor: Color {
        switch self {
        case .debit: Color.Transaction.debit
        case .credit: Color.Transaction.credit
        }
    }
}

//#Preview {
//    TransactionDetailView()
//}
