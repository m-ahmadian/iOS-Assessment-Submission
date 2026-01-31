//
//  TransactionListViewModel.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation
import Combine

@MainActor
final class TransactionListViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    @Published private(set) var isLoading: Bool = false
    
    private let repository: TransactionsRepositoryProtocol
    // @Published var errorMessage: String?
    
    init(repository: TransactionsRepositoryProtocol = TransactionsRepository()) {
        self.repository = repository
    }
    
    func load() async {
        isLoading = true
//        errorMessage = nil
        defer { isLoading = false }
        
        do {
            transactions = try await repository.fetchTransactions()
        } catch {
//            errorMessage = "Failed to load transactions."
        }
    }
}
