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
    @State private var isSearchPresented = false
    @State private var searchText: String = ""
    
    private enum Constants {
        static let navigationTitle = "Transactions"
        static let magnifyingGlassImageName = "magnifyingglass"
        static let transactionTypePicker = "Transaction Type"
        static let transactionTypePickerImageName = "chevron.down.circle.fill"
    }
    
    var body: some View {
        NavigationStack {
            listView
                .navigationTitle(Constants.navigationTitle)
                .navigationBarTitleDisplayMode(.inline)
                .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                .toolbarBackground(.brandRed, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar {
                    ToolbarItem(placement: .subtitle) {
                        filterMenu
                    }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            isSearchPresented = true
                        } label: {
                            Image(systemName: Constants.magnifyingGlassImageName)
                        }
                    }
                }
        }
        .task {
            await viewModel.load()
        }
        .sheet(item: $selectedTransaction) { transaction in
            TransactionDetailView(transaction: transaction)
        }
        .sheet(isPresented: $isSearchPresented) {
            searchBar
        }
    }
}

// MARK: - Views
extension TransactionListView {
    private var filterMenu: some View {
        Menu {
            Picker(Constants.transactionTypePicker, selection: $filter) {
                ForEach(TransactionFilter.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
        } label: {
            HStack(spacing: .spacing.small) {
                Text(filter.rawValue)
                    .frame(minWidth: .spacing.large)
                Image(systemName: Constants.transactionTypePickerImageName)
            }
            .font(.subheadline.weight(.medium))
            .padding(.vertical, .spacing.extraSmall)
            .padding(.horizontal, .spacing.medium)
            .background(.white.opacity(0.15))
            .clipShape(.capsule)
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
            .listStyle(.plain)
        }
    }
    
    // TODO: Move to its own view
    private var searchBar: some View {
        NavigationStack {
            List(filteredTransactions) { transaction in
                Button {
                    selectedTransaction = transaction
                } label: {
                    TransactionRowView(transaction: transaction)
                }
                .buttonStyle(.plain)
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search Transactions")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        isSearchPresented = false
                    }
                }
            }
        }
    }
}

// MARK: - Helpers
extension TransactionListView {
    private var filteredTransactions: [Transaction] {
        let filteredByType: [Transaction] = {
            switch filter {
            case .all: viewModel.transactions
            case .debit: viewModel.transactions.filter { $0.transactionType == .debit }
            case .credit: viewModel.transactions.filter { $0.transactionType == .credit}
            }
        }()
        
        let trimmedSearchText = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !trimmedSearchText.isEmpty else {
            return filteredByType
        }
        
        return filteredByType.filter {
            $0.merchantName.lowercased().contains(trimmedSearchText) ||
            ($0.description?.lowercased().contains(trimmedSearchText) ?? false)
        }
    }
}

#Preview {
    TransactionListView()
}
