//
//  HeaderFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-02.
//

import Foundation

public struct SectionHeaderFormatter {
    public static let shared = SectionHeaderFormatter()
    
    private let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = .current
        formatter.dateFormat = "MMM dd, yyyy"
        return formatter
    }()
    
    func format(_ data: Date) -> String {
        formatter.string(from: data).uppercased()
    }
}
