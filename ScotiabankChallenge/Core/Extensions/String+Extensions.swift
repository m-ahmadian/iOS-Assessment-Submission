//
//  String+Extensions.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

extension String {
    /// Returns the last 4 characters for display (e.g., card numbers).
    var last4: String {
        String(self.suffix(4))
    }
    
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    var isBlank: Bool {
        trimmed.isEmpty
    }
}
