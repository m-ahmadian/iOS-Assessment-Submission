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

enum TransactionsRepositoryError: Error {
    case fileNotFound
    case decodingFailed
}

final class TransactionsRepository: TransactionsRepositoryProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared, decoder: JSONDecoder = TransactionDateFormatter.shared.makeDecoder()) {
        self.session = session
        self.decoder = decoder
    }
    
    func fetchTransactions() async throws -> [Transaction] {
        guard let url = Bundle.main.url(forResource: "transaction-list", withExtension: "json") else {
            throw TransactionsRepositoryError.fileNotFound
        }
        
        let (data, _) = try await session.data(from: url)
        
        do {
            let response = try decoder.decode(TransactionListResponse.self, from: data)
            return response.transactions.sorted { $0.postedDate > $1.postedDate }
        } catch {
            throw TransactionsRepositoryError.decodingFailed
        }
    }
}
