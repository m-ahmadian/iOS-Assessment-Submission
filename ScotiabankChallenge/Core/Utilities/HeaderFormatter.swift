//
//  HeaderFormatter.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-02.
//

import Foundation

protocol SectionHeaderFormatting {
    func format(_ date: Date) -> String
}

struct SectionHeaderFormatter: SectionHeaderFormatting {
    static let shared = SectionHeaderFormatter()
    
    private init() {}
    
    private let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = .current
        formatter.dateFormat = "MMM dd, yyyy"
        return formatter
    }()
    
    func format(_ date: Date) -> String {
        formatter.string(from: date).uppercased()
    }
}
