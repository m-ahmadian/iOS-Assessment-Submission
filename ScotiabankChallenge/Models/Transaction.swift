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
struct Transaction: Decodable, Identifiable {
    let id: String
    let transactionType: TransactionType
    let merchantName: String
    let description: String?
    let amount: Amount
    // Possible to make posted date a String and convert to date later
    let postedDate: Date
    let fromAccount: String
    // Consider storing only last 4 characters of card number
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
}
