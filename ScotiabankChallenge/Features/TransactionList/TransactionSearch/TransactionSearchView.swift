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
    
    private enum Labels {
        static let navigationTitle = "Search"
        static let searchPrompt = "Search Transactions"
        static let doneButtonTitle = "Done"
        static let noResultsMessage = "No results"
        static let noResultsSubtitle = "Try searching with a different merchant or description."
    }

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
                            onSelect(transaction)
                        } label: {
                            TransactionRowView(transaction: transaction)
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle(Labels.navigationTitle)
            .brandedNavigationBar()
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: Labels.searchPrompt
            )
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(Labels.doneButtonTitle) {
                        onDone()
                    }
                }
            }
        }
    }
}

// MARK: - Helpers
private extension TransactionSearchView {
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
private extension TransactionSearchView {
    private var emptyStateView: some View {
        ContentUnavailableView(
            Labels.noResultsMessage,
            systemImage: Symbols.magnifyingGlass,
            description: Text(Labels.noResultsSubtitle)
        )
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

//#Preview {
//    TransactionSearchView()
//}
