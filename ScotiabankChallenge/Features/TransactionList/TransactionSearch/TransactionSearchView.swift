//
//  TransactionSearchView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-02.
//

import SwiftUI

struct TransactionSearchView: View {
    let transactions: [Transaction]
    @Binding var searchText: String
    @Binding var selectedTransaction: Transaction?
    let onDone: () -> Void

    private enum Symbols {
        static let magnifyingGlass = "magnifyingglass"
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if results.isEmpty && !searchText.isBlank {
                    emptyStateView
                } else {
                    List(results) { transaction in
                        Button {
                            selectedTransaction = transaction
                            onDone()
                        } label: {
                            TransactionRowView(transaction: transaction)
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(String.localized(.transactionSearchTitle))
            .brandedNavigationBar()
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: String.localized(.transactionSearchPrompt)
            )
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        onDone()
                    } label: {
                        Text(.transactionSearchDone)
                    }
                }
            }
        }
    }
}

// MARK: - Helpers
extension TransactionSearchView {
    private var results: [Transaction] {
        let query = searchText.trimmed
        guard !query.isEmpty else { return transactions }

        return transactions.filter { transaction in
            transaction.merchantName.localizedCaseInsensitiveContains(query) ||
            (transaction.description?.localizedCaseInsensitiveContains(query) ?? false)
        }
    }
}

// MARK: - Views
extension TransactionSearchView {
    private var emptyStateView: some View {
        ContentUnavailableView(
            String.localized(.transactionSearchEmptyTitle),
            systemImage: Symbols.magnifyingGlass,
            description: Text(.transactionSearchEmptySubtitle)
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}
