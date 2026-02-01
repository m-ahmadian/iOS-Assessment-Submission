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
    
    var body: some View {
        NavigationStack {
            listView
                .navigationTitle("Transactions")
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                .toolbarBackground(.brandRed, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .task {
            await viewModel.load()
        }
        .sheet(item: $selectedTransaction) { transaction in
            TransactionDetailView(transaction: transaction)
        }
    }
    
    // MARK: - Views
    @ViewBuilder
    private var listView: some View {
        if viewModel.isLoading {
            ProgressView()
        } else {
            List(viewModel.transactions) { transaction in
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

#Preview {
    TransactionListView()
}
