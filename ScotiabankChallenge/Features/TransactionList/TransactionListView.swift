//
//  TransactionListView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionListView: View {
    @StateObject private var viewModel = TransactionListViewModel()
    @State private var selectedTransaction: Transaction?
    @State private var filter: TransactionFilter = .all
    @State private var isFiltering = false
    
    var body: some View {
        NavigationStack {
            listView
                .navigationTitle("Transactions")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                .toolbarBackground(.brandRed, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .subtitle) {
                        filterMenu
                    }
                }
        }
        .task {
            await viewModel.load()
        }
        .sheet(item: $selectedTransaction) { transaction in
            TransactionDetailView(transaction: transaction)
        }
    }
}

// MARK: - Views
extension TransactionListView {
    private var filterMenu: some View {
        Menu {
            Picker("Transaction Type", selection: $filter) {
                ForEach(TransactionFilter.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
        } label: {
            HStack(spacing: .spacing.small) {
                Text(filter.rawValue)
                Image(systemName: isFiltering ? "chevron.up.circle.fill" : "chevron.down.circle.fill")
            }
            .font(.subheadline.weight(.medium))
            .padding(.vertical, .spacing.extraSmall)
            .padding(.horizontal, .spacing.medium)
            .foregroundStyle(.white)
        }
    }
    
    @ViewBuilder
    private var listView: some View {
        if viewModel.isLoading {
            ProgressView()
        } else {
            List(filteredTransactions) { transaction in
                Button {
                    selectedTransaction = transaction
                } label: {
                    TransactionRowView(transaction: transaction)
                }
                .buttonStyle(.plain) // This prevents the row from turning blue/highlighting
            }
        }
    }
}

// MARK: - Helpers
extension TransactionListView {
    private var filteredTransactions: [Transaction] {
        switch filter {
        case .all: viewModel.transactions
        case .debit: viewModel.transactions.filter { $0.transactionType == .debit }
        case .credit: viewModel.transactions.filter { $0.transactionType == .credit}
        }
    }
}

#Preview {
    TransactionListView()
}
