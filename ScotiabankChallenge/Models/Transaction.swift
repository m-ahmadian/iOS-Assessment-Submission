//
//  Transaction.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

// MARK: - Transaction History
struct TransactionListResponse: Decodable {
    let transactions: [Transaction]
}

// MARK: - Transaction Type
enum TransactionType: String, Decodable {
    case debit = "DEBIT"
    case credit = "CREDIT"
}

// MARK: - Amount
struct Amount: Decodable {
    let value: Double
    let currency: String
}

// MARK: - Transaction
struct Transaction: Decodable, Hashable, Identifiable {
    let id: String
    let transactionType: TransactionType
    let merchantName: String
    let description: String?
    let amount: Amount
    let postedDate: Date
    let fromAccount: String
    let fromCardNumber: String
    
    enum CodingKeys: String, CodingKey {
        case id = "key"
        case transactionType = "transaction_type"
        case merchantName = "merchant_name"
        case description
        case amount
        case postedDate = "posted_date"
        case fromAccount = "from_account"
        case fromCardNumber = "from_card_number"
    }
    
    static func == (lhs: Transaction, rhs: Transaction) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
