//
//  TransactionFilter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-01.
//

import Foundation

enum TransactionFilter: String, CaseIterable, Identifiable {
    var id: String { rawValue }
    
    case all = "All"
    case debit = "Debit"
    case credit = "Credit"
}
