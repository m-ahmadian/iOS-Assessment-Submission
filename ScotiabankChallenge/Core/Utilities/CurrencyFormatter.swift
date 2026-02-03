//
//  CurrencyFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

public struct CurrencyFormatter {
    public static let shared = CurrencyFormatter()
    
    /* NOTE:
    This formatter is intentionally simplified to assume a single currency (CAD)
    for this challenge. If multi-currency support is added in the future, this
    should be refactored to cache NumberFormatter instances per currency code
    (e.g. [String: NumberFormatter]) to avoid shared mutation and improve
    correctness and performance. */
    private let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "CAD"
        formatter.locale = .current
        return formatter
    }()
    
    func format(_ value: Double) -> String {
        formatter.string(from: NSNumber(value: value)) ?? "$0.00"
    }
}
