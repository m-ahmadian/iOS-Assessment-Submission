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
    
    private enum Constants {
        static let toolTipImageName = "buddy-tip-icon"
        static let showLessText = "Show less"
        static let showMoreText = "Show more"
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: .spacing.medium) {
            Image(Constants.toolTipImageName)
                .font(.title3)
                .padding(.top, .spacing.extraSmall)
                .foregroundStyle(.secondary)
            
            VStack(alignment: .leading, spacing: .spacing.small) {
                Text(isExpanded ? (collapsedText + " " + expandedText) : collapsedText)
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle()
                    }
                } label: {
                    Text(isExpanded ? Constants.showLessText : Constants.showMoreText)
                        .font(.subheadline.weight(.semibold))
                }
            }
            
            Spacer(minLength: .spacing.none)
        }
        .padding(.spacing.medium)
        .background(Color(.secondarySystemBackground))
        // TODO: continuous
        .clipShape(RoundedRectangle(cornerRadius: .radius.large, style: .continuous))
        
    }
}

//#Preview {
//    ToolTipView()
//}
