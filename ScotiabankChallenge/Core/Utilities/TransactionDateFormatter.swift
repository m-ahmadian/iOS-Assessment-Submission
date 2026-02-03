//
//  TransactionPostedDateFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation

enum TransactionDateFormatter {
    // Creates a fresh decoder per fetch
    static func makeDecoder() -> JSONDecoder {
        let formatter = DateFormatter()
        formatter.locale = .current
        // Matches the `posted_date` format in the transaction JSON payload.
        formatter.dateFormat = "yyyy-MM-dd"
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(formatter)
        return decoder
    }
}
