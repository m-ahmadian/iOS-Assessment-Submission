//
//  TransactionFilter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-01.
//

import Foundation

enum TransactionFilter: String, CaseIterable, Identifiable {
    var id: String { rawValue }
    case all, debit, credit

    var localizedLabel: String {
        switch self {
        case .all: .localized(.transactionFilterAll)
        case .debit: .localized(.transactionFilterDebit)
        case .credit: .localized(.transactionFilterCredit)
        }
    }
}
