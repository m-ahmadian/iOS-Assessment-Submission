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
    let onSelect: (Transaction) -> Void
    let onDone: () -> Void
    
    private enum Constants {
        static let navigationTitle = "Search Results"
        static let searchPrompt = "Search Transactions"
        static let doneButtonTitle = "Done"
        static let magnifyingGlassName = "magnifyingglass"
        static let noResultsMessage = "No transactions match your search."
        static let noResultsSubtitle = "Try searching with a different merchant or description."
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if results.isEmpty && !searchText.isBlank {
                    emptyStateView
                } else {
                    List(results) { transaction in
                        Button {
                            onSelect(transaction)
                        } label: {
                            TransactionRowView(transaction: transaction)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .navigationTitle(Constants.navigationTitle)
            .brandedNavigationBar()
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: Constants.searchPrompt
            )
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(Constants.doneButtonTitle) {onDone() }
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
        VStack(spacing: 12) {
            Image(systemName: Constants.magnifyingGlassName)
                .font(.system(size: 36))
                .foregroundStyle(.secondary)

            Text(Constants.noResultsMessage)
                .font(.headline)

            Text(Constants.noResultsSubtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

//#Preview {
//    TransactionSearchView()
//}
