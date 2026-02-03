//
//  TransactionPostedDateFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation

struct TransactionDateFormatter {
    static let shared = TransactionDateFormatter()
    
    private let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = .current
        // Matches the `posted_date` format in the transaction JSON payload.
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
    
    func makeDecoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(formatter)
        return decoder
    }
}
