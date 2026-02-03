//
//  ToolTipView.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-01.
//

import SwiftUI

struct ToolTipView: View {
    let collapsedText: String
    let expandedText: String
    
    @State private var isExpanded = false
    
    private enum Assets {
        static let tipIcon = "buddy-tip-icon"
    }

    private enum Labels {
        static let collapseButtonTitle: String = .localize(.transactionTooltipCollapse)
        static let expandButtonTitle: String = .localize(.transactionTooltipExpand)
        static let collapseAccessibilityLabel: String = .localize(.transactionTooltipCollapseAccessibility)
        static let expandAccessibilityLabel: String = .localize(.transactionTooltipExpandAccessibility)
        static let toggleHint: String = .localize(.transactionTooltipToggleHint)
    }

    private enum Layout {
        static let iconWidth: CGFloat = 36
        static let iconHeight: CGFloat = 24
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: .spacing.medium) {
            Image(Assets.tipIcon)
                .resizable()
                .frame(width: Layout.iconWidth, height: Layout.iconHeight)
                .padding(.top, .spacing.extraSmall)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: .spacing.small) {
                VStack(alignment: .leading, spacing: .spacing.medium) {
                    Text(collapsedText)
                    
                    if isExpanded {
                        Text(expandedText)
                            .transition(.opacity)
                    }
                }
                .font(.subheadline)
                .foregroundStyle(.primary)
                
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle()
                    }
                } label: {
                    Text(isExpanded ? Labels.collapseButtonTitle : Labels.expandButtonTitle)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.blue)
                }
                .accessibilityLabel(isExpanded ? Labels.collapseAccessibilityLabel : Labels.expandAccessibilityLabel)
                .accessibilityHint(Labels.toggleHint)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.spacing.medium)
        .background(Color(.secondarySystemBackground))
        .clipShape(
            RoundedRectangle(cornerRadius: .radius.large, style: .continuous)
        )
    }
}
