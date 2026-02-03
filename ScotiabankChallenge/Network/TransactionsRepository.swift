//
//  TransactionsRepository.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

protocol TransactionsRepositoryProtocol {
    func fetchTransactions() async throws -> [Transaction]
}

final class TransactionsRepository: TransactionsRepositoryProtocol {
    func fetchTransactions() async throws -> [Transaction] {
        guard let url = Bundle.main.url(forResource: "transaction-list", withExtension: "json") else {
            throw NSError(domain: "TransactionsRepository", code: 0, userInfo: nil)
        }
        
        let data = try Data(contentsOf: url)
        // TODO: Take the decoder out of func, so it does not create one everytime
        let decoder = JSONDecoder()
        // TODO: Create Date Formatter
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        decoder.dateDecodingStrategy = .formatted(dateFormatter)
        let transactions = try decoder.decode(TransactionListResponse.self, from: data)
        
        // TODO: Sort from most recent
        return transactions.transactions.sorted { $0.postedDate > $1.postedDate }
    }
}
