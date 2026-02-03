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

enum TransactionsRepositoryError: Error, Equatable {
    case fileNotFound
    case decodingFailed
    case unknown

    var message: String {
        switch self {
        case .fileNotFound: "Transaction data could not be found."
        case .decodingFailed: "Transaction data could not be read."
        case .unknown: "Something went wrong while loading transactions."
        }
    }
}

final class TransactionsRepository: TransactionsRepositoryProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let resourceURL: URL?
    private let bundle: Bundle
    
    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = TransactionDateFormatter.shared.makeDecoder(),
        resourceURL: URL? = nil,
        bundle: Bundle = .main
    ) {
        self.session = session
        self.decoder = decoder
        self.resourceURL = resourceURL
        self.bundle = bundle
    }
    
    func fetchTransactions() async throws -> [Transaction] {
        let url = resourceURL ?? bundle.url(forResource: "transaction-list", withExtension: "json")
        guard let url else {
            throw TransactionsRepositoryError.fileNotFound
        }
        
        let (data, _) = try await session.data(from: url)
        
        do {
            let response = try decoder.decode(TransactionListResponse.self, from: data)
            return response.transactions.sorted { $0.postedDate > $1.postedDate }
        } catch is DecodingError {
            throw TransactionsRepositoryError.decodingFailed
        } catch {
            throw TransactionsRepositoryError.unknown
        }
    }
}
