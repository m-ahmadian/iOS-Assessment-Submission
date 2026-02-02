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
    
    private var results: [Transaction] {
        let query = searchText.trimmed
        guard !query.isEmpty else { return transactions }

        return transactions.filter { transaction in
            transaction.merchantName.localizedCaseInsensitiveContains(query) ||
            (transaction.description?.localizedCaseInsensitiveContains(query) ?? false)
        }
    }
    
    var body: some View {
        NavigationStack {
            List(results) { transaction in
                Button {
                    onSelect(transaction)
                } label: {
                    TransactionRowView(transaction: transaction)
                }
                .buttonStyle(.plain)
            }
            .navigationTitle("Search Results")
            .brandedNavigationBar()
            .searchable(text: $searchText, prompt: "Search Transactions")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {onDone() }
                }
            }
        }
    }
}

//#Preview {
//    TransactionSearchView()
//}
