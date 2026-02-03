//
//  View+Extensions.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-01.
//

import SwiftUI

// MARK: - NavigationBar
struct BrandedNavigationBar: ViewModifier {
    func body(content: Content) -> some View {
        content
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackgroundVisibility(.visible, for: .navigationBar)
            .toolbarBackground(.accent, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

// MARK: - ButtonStyle
struct PrimaryButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding(.vertical, .spacing.large)
            .background(Color.accentColor.opacity(0.9))
            .foregroundStyle(.white)
            .clipShape(
                RoundedRectangle(cornerRadius: Radius.large, style: .continuous)
            )
    }
}

// MARK: - Primary Button
struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .primaryButtonStyle()
        }
    }
}

// MARK: - View Extension
extension View {
    func brandedNavigationBar() -> some View {
        modifier(BrandedNavigationBar())
    }
    
    func primaryButtonStyle() -> some View {
        modifier(PrimaryButtonStyle())
    }
}

extension Text {
    init(_ key: TranslationKey) {
        self.init(String.localized(key))
    }
}
