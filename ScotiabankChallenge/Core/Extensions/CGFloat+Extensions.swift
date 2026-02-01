//
//  CGFloat+Extensions.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import Foundation

// MARK: - Spacing
public enum Spacing {
    /// 0 pt
    public static let none: CGFloat = .zero
    /// 4 pt
    public static let extraSmall: CGFloat = 4
    /// 8 pt
    public static let small: CGFloat = 8
    /// 12 pt
    public static let medium: CGFloat = 12
    /// 16 pt
    public static let large: CGFloat = 16
    /// 20 pt
    public static let extraLarge: CGFloat = 20
}

// MARK: - Radius
public enum Radius {
    /// 4 pt
    public static let small: CGFloat = 4
    /// 8 pt
    public static let medium: CGFloat = 8
    /// 12 pt
    public static let large: CGFloat = 12
    /// 16
    public static let extraLarge: CGFloat = 16
}

public extension CGFloat {
    static var spacing = Spacing.self
    static var radius = Radius.self
}

// TODO: Improve
