//
//  MockTransactionsRepository.swift
//  ScotiabankChallengeTests
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation
@testable import ScotiabankChallenge

struct MockTransactionsRepository: TransactionsRepositoryProtocol {
    let result: Result<[Transaction], Error>
    
    func fetchTransactions() async throws -> [Transaction] {
        try result.get()
    }
}
