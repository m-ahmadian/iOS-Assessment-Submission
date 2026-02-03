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
    private let currencyFormatter: CurrencyFormatting
    
    @State private var selectedTransaction: Transaction?
    @State private var isSearchPresented = false

    private enum Symbols {
        static let magnifyingGlass = "magnifyingglass"
        static let filterChevron = "chevron.down.circle.fill"
        static let warningTriangle = "exclamationmark.triangle"
    }

    init(
        viewModel: TransactionListViewModel,
        headerFormatter: SectionHeaderFormatting = SectionHeaderFormatter.shared,
        currencyFormatter: CurrencyFormatting = CurrencyFormatter.shared
    ) {
        _viewModel = StateObject(wrappedValue: viewModel)
        self.headerFormatter = headerFormatter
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
                transactions: flatFilteredTransactions,
                searchText: $viewModel.searchText,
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

// MARK: - Views & Helpers

extension TransactionListView {
    private var filterMenu: some View {
        Menu {
            Picker(String.localized(.transactionListTypePicker), selection: $viewModel.filter) {
                ForEach(TransactionFilter.allCases) { option in
                    Text(option.localizedLabel).tag(option)
                }
            }
        } label: {
            HStack(spacing: .spacing.small) {
                Text(viewModel.filter.localizedLabel)
                    .frame(minWidth: .spacing.large)
                Image(systemName: Symbols.filterChevron)
            }
            .font(.subheadline.weight(.medium))
        }
        .accessibilityLabel(Text(.transactionListFilterMenuLabel))
        .accessibilityValue(viewModel.filter.localizedLabel)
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
            List(viewModel.transactionGroups) { group in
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
    private var flatFilteredTransactions: [Transaction] {
        viewModel.transactionGroups.flatMap { $0.transactions }
    }
    
    private func clearSearch() {
        viewModel.searchText = ""
    }
}

// MARK: - Transaction Group
struct TransactionGroup: Identifiable {
    let id = UUID()
    let date: Date
    let transactions: [Transaction]
}
