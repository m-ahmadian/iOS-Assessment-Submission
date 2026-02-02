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
                .brandedNavigationBar()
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
        .sheet(isPresented: $isSearchPresented) {
            TransactionSearchView(transactions: filteredTransactions, searchText: $searchText) { transaction in
                selectedTransaction = transaction
            } onDone: {
                isSearchPresented = false
            }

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
            List(groupedTransactions) { group in
                Section {
                    ForEach(group.transactions) { transaction in
                        NavigationLink {
                            TransactionDetailView(transaction: transaction)
                        } label: {
                            TransactionRowView(transaction: transaction)
                        }
                    }
                } header: {
                    dateHeader(for: group.date)
                }
            }
            .listStyle(.plain)
        }
    }
    
    private func dateHeader(for date: Date) -> some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(SectionHeaderFormatter.shared.format(date).uppercased())
                .font(.system(size: 13, weight: .bold, design: .default))
                .italic()
                .foregroundColor(.primary)
                .padding(.vertical, .spacing.medium)
                .padding(.horizontal, .spacing.extraLarge)
            
            // Bottom border
            Rectangle()
                .fill(Color.black)
                .frame(height: 1)
        }
        .listRowInsets(EdgeInsets()) // Removes default padding around the header
        .background(Color(uiColor: .systemBackground))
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
        
        let trimmedSearchText = searchText.trimmed.lowercased()
        guard !trimmedSearchText.isEmpty else {
            return filteredByType
        }
        
        return filteredByType.filter {
            $0.merchantName.lowercased().contains(trimmedSearchText) ||
            ($0.description?.lowercased().contains(trimmedSearchText) ?? false)
        }
    }
    
    private var groupedTransactions: [TransactionGroup] {
        let grouped = Dictionary(grouping: filteredTransactions) { transactions in
            Calendar.current.startOfDay(for: transactions.postedDate)
        }
        
        return grouped.map {
            TransactionGroup(date: $0.key, transactions: $0.value)
        }
        .sorted { $0.date > $1.date }
    }
}

// MARK: - Transaction Group
struct TransactionGroup: Identifiable {
    let id = UUID()
    let date: Date
    let transactions: [Transaction]
}

#Preview {
    TransactionListView()
}
