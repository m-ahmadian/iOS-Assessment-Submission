//
//  TransactionListView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

struct TransactionListView: View {
    @StateObject private var viewModel: TransactionListViewModel
    private let headerFormatter: SectionHeaderFormatting
    private let calendar: Calendar
    private let currencyFormatter: CurrencyFormatting
    @State private var selectedTransaction: Transaction?
    @State private var filter: TransactionFilter = .all
    @State private var isSearchPresented = false
    @State private var searchText: String = ""

    private enum Symbols {
        static let magnifyingGlass = "magnifyingglass"
        static let filterChevron = "chevron.down.circle.fill"
        static let warningTriangle = "exclamationmark.triangle"
    }

    init(
        viewModel: TransactionListViewModel,
        headerFormatter: SectionHeaderFormatting = SectionHeaderFormatter(),
        calendar: Calendar = .current,
        currencyFormatter: CurrencyFormatting = CurrencyFormatter()
    ) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.headerFormatter = headerFormatter
        self.calendar = calendar
        self.currencyFormatter = currencyFormatter
    }
    
    var body: some View {
        NavigationStack {
            listView
                .navigationTitle(String.localized(.transactionListTitle))
                .brandedNavigationBar()
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) { filterMenu }
                    
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            isSearchPresented = true
                        } label: {
                            Image(systemName: Symbols.magnifyingGlass)
                        }
                        .accessibilityLabel(Text(.transactionListSearchButtonLabel))
                    }
                }
                .navigationDestination(item: $selectedTransaction) { transaction in
                    TransactionDetailView(transaction: transaction)
                }
        }
        .task {
            await viewModel.load()
        }
        .sheet(isPresented: $isSearchPresented) {
            TransactionSearchView(
                transactions: filteredTransactions,
                searchText: $searchText,
                selectedTransaction: $selectedTransaction
            ) {
                isSearchPresented = false
            }
        }
        .onChange(of: isSearchPresented) { _, isPresented in
            if !isPresented { clearSearch() }
        }
    }
}

// MARK: - Views

extension TransactionListView {
    private var filterMenu: some View {
        Menu {
            Picker(String.localized(.transactionListTypePicker), selection: $filter) {
                ForEach(TransactionFilter.allCases) { option in
                    Text(option.localizedLabel).tag(option)
                }
            }
        } label: {
            HStack(spacing: .spacing.small) {
                Text(filter.localizedLabel)
                    .frame(minWidth: .spacing.large)
                Image(systemName: Symbols.filterChevron)
            }
            .font(.subheadline.weight(.medium))
        }
        .accessibilityLabel(Text(.transactionListFilterMenuLabel))
        .accessibilityValue(filter.localizedLabel)
        .accessibilityHint(Text(.transactionListFilterMenuHint))
    }
    
    @ViewBuilder
    private var listView: some View {
        if viewModel.isLoading {
            ProgressView()
                .accessibilityLabel(Text(.transactionListLoadingLabel))
        } else if let errorMessage = viewModel.errorMessage {
            loadErrorView(message: errorMessage)
        } else {
            List(groupedTransactions) { group in
                Section {
                    ForEach(group.transactions) { transaction in
                        NavigationLink {
                            TransactionDetailView(transaction: transaction)
                        } label: {
                            TransactionRowView(
                                transaction: transaction,
                                currencyFormatter: currencyFormatter
                            )
                        }
                    }
                } header: {
                    dateHeader(for: group.date)
                }
            }
            .listStyle(.plain)
        }
    }

    private func loadErrorView(message: String) -> some View {
        ContentUnavailableView(
            String.localized(.transactionListLoadErrorTitle),
            systemImage: Symbols.warningTriangle,
            description: Text(message)
        )
    }
    
    private func dateHeader(for date: Date) -> some View {
        VStack(alignment: .leading, spacing: .spacing.none) {
            Text(headerFormatter.format(date))
                .font(.system(size: 13, weight: .bold, design: .default))
                .italic()
                .foregroundColor(.primary)
                .padding(.vertical, .spacing.medium)
                .padding(.horizontal, .spacing.extraLarge)
                .accessibilityAddTraits(.isHeader)
            
            // Bottom border
            Rectangle()
                .fill(Color.black)
                .frame(height: 1)
        }
        .listRowInsets(EdgeInsets())  // Removes default padding around the header
        .background(Color(uiColor: .systemBackground))
    }
}

// MARK: - Helpers

extension TransactionListView {
    private var filteredTransactions: [Transaction] {
        // Apply type filter first, then refine using the search query.
        let transactionsByType: [Transaction] = {
            switch filter {
            case .all: viewModel.transactions
            case .debit: viewModel.transactions.filter { $0.transactionType == .debit }
            case .credit: viewModel.transactions.filter { $0.transactionType == .credit }
            }
        }()
        
        let trimmedSearchText = searchText.trimmed
        guard !trimmedSearchText.isEmpty else {
            return transactionsByType
        }
        
        return transactionsByType.filter { transaction in
            transaction.merchantName.localizedCaseInsensitiveContains(trimmedSearchText) ||
            (transaction.description?.localizedCaseInsensitiveContains(trimmedSearchText) ?? false)
        }
    }
    
    private var groupedTransactions: [TransactionGroup] {
        let grouped = Dictionary(grouping: filteredTransactions) { transaction in
            // Group by local calendar day for list sections.
            calendar.startOfDay(for: transaction.postedDate)
        }
        
        return grouped.map { date, transactions in
            TransactionGroup(
                date: date,
                transactions: transactions.sorted { $0.postedDate > $1.postedDate }
            )
        }
        .sorted { $0.date > $1.date }
    }
    
    private func clearSearch() {
        searchText = ""
    }
}

// MARK: - Transaction Group
private struct TransactionGroup: Identifiable {
    let id = UUID()
    let date: Date
    let transactions: [Transaction]
}
