//
//  TransactionListViewModel.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Combine
import Foundation

@MainActor
final class TransactionListViewModel: ObservableObject {
    @Published private(set) var transactionGroups: [TransactionGroup] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    @Published var filter: TransactionFilter = .all {
        didSet { processTransactions() }
    }
    @Published var searchText: String = "" {
        didSet { processTransactions() }
    }
    
    // Stores the raw fetch result
    private var allTransactions: [Transaction] = []
    private let calendar: Calendar
    private let repository: TransactionsRepositoryProtocol
    
    init(calendar: Calendar = .current, repository: TransactionsRepositoryProtocol = TransactionsRepository()) {
            self.calendar = calendar
            self.repository = repository
        }
    
    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            let fetchedTransactions = try await repository.fetchTransactions()
            self.allTransactions = fetchedTransactions
            processTransactions()
        } catch {
            let repositoryError = error as? TransactionsRepositoryError ?? .unknown
            errorMessage = repositoryError.message
        }
    }
    
    private func processTransactions() {
        let filtered = allTransactions.filter { transaction in
            let matchesType = (filter == .all) ||
            (filter == .debit && transaction.transactionType == .debit) ||
            (filter == .credit && transaction.transactionType == .credit)
            
            let trimmedQuery = searchText.trimmingCharacters(in: .whitespaces)
            let matchesSearch = trimmedQuery.isEmpty ||
            transaction.merchantName.localizedCaseInsensitiveContains(trimmedQuery) ||
            (transaction.description?.localizedCaseInsensitiveContains(trimmedQuery) ?? false)
            
            return matchesType && matchesSearch
        }
        
        self.transactionGroups = groupTransactions(filtered)
    }
    
    private func groupTransactions(_ transactions: [Transaction]) -> [TransactionGroup] {
        let grouped = Dictionary(grouping: transactions) {
            Calendar.current.startOfDay(for: $0.postedDate)
        }
        
        return grouped.map { date, transactions in
            TransactionGroup(
                date: date,
                transactions: transactions.sorted { $0.postedDate > $1.postedDate }
            )
        }
        .sorted { $0.date > $1.date }
    }
}
