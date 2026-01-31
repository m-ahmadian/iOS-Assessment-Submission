//
//  CurrencyFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

public struct CurrencyFormatter {
    public static let shared = CurrencyFormatter()
    
    private let formatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "CAD"
        return formatter
    }()
    
    func format(_ value: Double, currencyCode: String? = nil) -> String {
        if let currencyCode {
            formatter.currencyCode = currencyCode
        }
        return formatter.string(from: NSNumber(value: value)) ?? "$0.00"
    }
}
