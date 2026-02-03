//
//  TransactionListViewModelTests.swift
//  ScotiabankChallengeTests
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation
import Testing
@testable import ScotiabankChallenge

struct TransactionListViewModelTests {
    @Test @MainActor func load_success_updatesTransactions() async {
        let transaction = Transaction(
            id: "1",
            transactionType: .debit,
            merchantName: "Test",
            description: nil,
            amount: Amount(value: 5, currency: "CAD"),
            postedDate: Date(),
            fromAccount: "Account",
            fromCardNumber: "1234"
        )
        let repository = MockTransactionsRepository(result: .success([transaction]))
        let viewModel = TransactionListViewModel(repository: repository)
        
        await viewModel.load()
        
        #expect(viewModel.transactions.count == 1)
        #expect(viewModel.transactions.first?.merchantName == "Test")
        #expect(viewModel.isLoading == false)
    }
    
    @Test @MainActor func load_failure_keepsTransactionsEmpty() async {
        enum TestError: Error { case failed }
        let repository = MockTransactionsRepository(result: .failure(TestError.failed))
        let viewModel = TransactionListViewModel(repository: repository)
        
        await viewModel.load()
        
        #expect(viewModel.transactions.isEmpty)
        #expect(viewModel.isLoading == false)
    }
}
