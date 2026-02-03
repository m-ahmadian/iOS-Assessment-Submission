//
//  TransactionsRepository.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

// MARK: - Protocol
// Sendable so it can be passed between the background Repo and the MainActor ViewModel
protocol TransactionsRepositoryProtocol: Sendable {
    func fetchTransactions() async throws -> [Transaction]
}

// MARK: - Errors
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

// MARK: - Repository
final class TransactionsRepository: TransactionsRepositoryProtocol {
    private let session: URLSession
    private let decoderFactory: @Sendable () -> JSONDecoder
    private let resourceURL: URL?
    private let bundle: Bundle
    
    init(
        session: URLSession = .shared,
        decoderFactory: @escaping @Sendable () -> JSONDecoder = { TransactionDateFormatter.makeDecoder() },
        resourceURL: URL? = nil,
        bundle: Bundle = .main
    ) {
        self.session = session
        self.decoderFactory = decoderFactory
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
            let decoder = decoderFactory()
            let response = try decoder.decode(TransactionListResponse.self, from: data)
            return response.transactions.sorted { $0.postedDate > $1.postedDate }
        } catch is DecodingError {
            throw TransactionsRepositoryError.decodingFailed
        } catch {
            throw TransactionsRepositoryError.unknown
        }
    }
}
