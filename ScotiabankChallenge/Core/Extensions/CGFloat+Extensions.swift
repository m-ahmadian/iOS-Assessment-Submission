//
//  CGFloat+Extensions.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

// MARK: - Spacing
enum Spacing {
    /// 0 pt
    static let none: CGFloat = .zero
    /// 4 pt
    static let extraSmall: CGFloat = 4
    /// 8 pt
    static let small: CGFloat = 8
    /// 12 pt
    static let medium: CGFloat = 12
    /// 16 pt
    static let large: CGFloat = 16
    /// 20 pt
    static let extraLarge: CGFloat = 20
}

// MARK: - Radius
enum Radius {
    /// 4 pt
    static let small: CGFloat = 4
    /// 8 pt
    static let medium: CGFloat = 8
    /// 12 pt
    static let large: CGFloat = 12
    /// 16
    static let extraLarge: CGFloat = 16
}

/// Design tokens used across the app for consistent spacing and corner radius.
extension CGFloat {
    static var spacing = Spacing.self
    static var radius = Radius.self
}
