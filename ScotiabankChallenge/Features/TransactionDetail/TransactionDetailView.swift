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
    
    private enum Assets {
        static let headerIcon = "success-icon"
    }

    private enum Labels {
        static let closeButtonTitle: String = .localize(.transactionDetailClose)
        static let navigationTitle: String = .localize(.transactionDetailTitle)
    }

    private enum Layout {
        static let headerIconPointSize: CGFloat = 44
    }

    private enum TooltipCopy {
        static let collapsedText: String = .localize(.transactionDetailProcessingCollapsed)
        static let expandedText: String = .localize(.transactionDetailProcessingExpanded)
    }
    
    var body: some View {
        // Allow smaller screens to scroll when content doesn't fit.
        ScrollView {
            VStack(spacing: .spacing.large) {
                header
                detailsCard
                ToolTipView(
                    collapsedText: TooltipCopy.collapsedText,
                    expandedText: TooltipCopy.expandedText
                )
            }
            .padding(.spacing.large)
        }
        .navigationTitle(Labels.navigationTitle)
        .brandedNavigationBar()
        .safeAreaInset(edge: .bottom) {
            closeButton
        }
    }
    
    // MARK: - Views
    private var header: some View {
        VStack(spacing: .spacing.medium) {
            Image(Assets.headerIcon)
                .renderingMode(.template)
                .font(.system(size: Layout.headerIconPointSize))
                .foregroundStyle(transaction.transactionType.headerTintColor)
                .accessibilityHidden(true)
            
            Text(transaction.transactionType.headerTitle)
                .font(.title3.weight(.medium))
                .padding(.top, .spacing.extraSmall)
        }
        .padding(.top, .spacing.extraSmall)
    }
    
    private var detailsCard: some View {
        VStack(alignment: .leading, spacing: .spacing.medium) {
            detailsCardContent
        }
    }

    private var detailsCardContent: some View {
        VStack(alignment: .leading, spacing: .spacing.large) {
            fromSection
            Divider()
            amountSection
        }
        .padding(.spacing.medium)
        .background(Color(.systemBackground))
    }

    private var fromSection: some View {
        VStack(alignment: .leading, spacing: .spacing.small) {
            Text(String.localize(.transactionDetailFrom))
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack(spacing: .spacing.extraSmall) {
                Text(transaction.fromAccount)
                    .font(.body)
                    .foregroundStyle(.primary)
                
                Text(String(format: String.localize(.transactionDetailFromCardSuffix), transaction.fromCardNumber.last4))
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var amountSection: some View {
        VStack(alignment: .leading, spacing: .spacing.small) {
            Text(String.localize(.transactionDetailAmount))
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            AmountView(value: transaction.amount.value, sign: .none)
        }
        .accessibilityElement(children: .combine)
    }
    
    private var closeButton: some View {
        PrimaryButton(title: Labels.closeButtonTitle) { dismiss() }
            .padding(.spacing.large)
    }
}

extension TransactionType {
    fileprivate var headerTitle: String {
        switch self {
        case .debit: .localize(.transactionDetailTypeDebit)
        case .credit: .localize(.transactionDetailTypeCredit)
        }
    }

    fileprivate var headerTintColor: Color {
        switch self {
        case .debit: Color.TransactionTypePalette.debit
        case .credit: Color.TransactionTypePalette.credit
        }
    }
}
