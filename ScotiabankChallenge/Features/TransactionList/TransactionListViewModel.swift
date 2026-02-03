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
    @Published var transactions: [Transaction] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    private let repository: TransactionsRepositoryProtocol
    init(repository: TransactionsRepositoryProtocol = TransactionsRepository()) {
        self.repository = repository
    }
    
    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do {
            transactions = try await repository.fetchTransactions()
        } catch {
            let repositoryError = error as? TransactionsRepositoryError ?? .unknown
            errorMessage = repositoryError.message
        }
    }
}
