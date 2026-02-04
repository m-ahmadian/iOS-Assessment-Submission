//
//  TransactionsRepositoryTests.swift
//  ScotiabankChallengeTests
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation
import Testing
@testable import ScotiabankChallenge

struct TransactionsRepositoryTests {
    @Test func fetchTransactions_sortsByPostedDateDescending() async throws {
        let fileURL = try TestHelpers.writeTemporaryJSON(TransactionsRepositoryTests.mockTransactionsJSON)
        let repository = TransactionsRepository(resourceURL: fileURL)
        
        let transactions = try await repository.fetchTransactions()
        
        #expect(transactions.count == 2)
        #expect(transactions.first?.merchantName == "Newest")
        #expect(transactions.last?.merchantName == "Oldest")
    }
    
    @Test func fetchTransactions_throwsFileNotFound_whenResourceMissing() async {
        final class BundleToken: NSObject {}
        let repository = TransactionsRepository(bundle: Bundle(for: BundleToken.self))
        
        await #expect(throws: TransactionsRepositoryError.fileNotFound) {
            _ = try await repository.fetchTransactions()
        }
    }

    @Test func fetchTransactions_throwsDecodingFailed_whenJSONInvalid() async throws {
        let fileURL = try TestHelpers.writeTemporaryJSON(TransactionsRepositoryTests.invalidTransactionsJSON)
        let repository = TransactionsRepository(resourceURL: fileURL)

        await #expect(throws: TransactionsRepositoryError.decodingFailed) {
            _ = try await repository.fetchTransactions()
        }
    }
}

// MARK: - Helpers
extension TransactionsRepositoryTests {
    fileprivate static let mockTransactionsJSON: String = """
        {
          "transactions": [
            {
              "key": "1",
              "transaction_type": "DEBIT",
              "merchant_name": "Oldest",
              "amount": { "value": 10, "currency": "CAD" },
              "posted_date": "2021-03-01",
              "from_account": "A",
              "from_card_number": "1234"
            },
            {
              "key": "2",
              "transaction_type": "CREDIT",
              "merchant_name": "Newest",
              "amount": { "value": 20, "currency": "CAD" },
              "posted_date": "2021-04-01",
              "from_account": "B",
              "from_card_number": "5678"
            }
          ]
        }
        """

    fileprivate static let invalidTransactionsJSON: String = """
        { "not_transactions": [] }
        """
}
private enum TestHelpers {
    static func writeTemporaryJSON(_ json: String) throws -> URL {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        let fileURL = directory.appendingPathComponent("transaction-list.json")
        
        guard let data = json.data(using: .utf8) else {
            throw CocoaError(.fileWriteUnknown)
        }
        
        try data.write(to: fileURL)
        return fileURL
    }
}
