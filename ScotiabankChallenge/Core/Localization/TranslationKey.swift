//
//  TranslationKey.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation

struct TranslationKey: ExpressibleByStringLiteral, Hashable, Sendable {
    let key: String

    init(stringLiteral value: StringLiteralType) {
        self.key = value
    }
}

extension TranslationKey {
    static let transactionListTitle: TranslationKey = "transaction.list.title"
    static let transactionListTypePicker: TranslationKey = "transaction.list.type_picker"
    static let transactionListLoadErrorTitle: TranslationKey = "transaction.list.load_error.title"
    static let transactionListFilterMenuLabel: TranslationKey = "transaction.list.filter.menu.label"
    static let transactionListFilterMenuHint: TranslationKey = "transaction.list.filter.menu.hint"
    static let transactionListSearchButtonLabel: TranslationKey = "transaction.list.search.button.label"
    static let transactionListLoadingLabel: TranslationKey = "transaction.list.loading.label"

    static let transactionSearchTitle: TranslationKey = "transaction.search.title"
    static let transactionSearchPrompt: TranslationKey = "transaction.search.prompt"
    static let transactionSearchDone: TranslationKey = "transaction.search.done"
    static let transactionSearchEmptyTitle: TranslationKey = "transaction.search.empty.title"
    static let transactionSearchEmptySubtitle: TranslationKey = "transaction.search.empty.subtitle"

    static let transactionDetailTitle: TranslationKey = "transaction.detail.title"
    static let transactionDetailClose: TranslationKey = "transaction.detail.close"
    static let transactionDetailFrom: TranslationKey = "transaction.detail.from"
    static let transactionDetailAmount: TranslationKey = "transaction.detail.amount"
    static let transactionDetailTypeDebit: TranslationKey = "transaction.detail.type.debit"
    static let transactionDetailTypeCredit: TranslationKey = "transaction.detail.type.credit"
    static let transactionDetailProcessingCollapsed: TranslationKey = "transaction.detail.processing.collapsed"
    static let transactionDetailProcessingExpanded: TranslationKey = "transaction.detail.processing.expanded"
    static let transactionDetailFromCardSuffix: TranslationKey = "transaction.detail.from.card_suffix"

    static let transactionTooltipCollapse: TranslationKey = "transaction.tooltip.collapse"
    static let transactionTooltipExpand: TranslationKey = "transaction.tooltip.expand"
    static let transactionTooltipCollapseAccessibility: TranslationKey = "transaction.tooltip.collapse.accessibility"
    static let transactionTooltipExpandAccessibility: TranslationKey = "transaction.tooltip.expand.accessibility"
    static let transactionTooltipToggleHint: TranslationKey = "transaction.tooltip.toggle.hint"

    static let transactionRowOpenDetailsHint: TranslationKey = "transaction.row.open_details.hint"
    static let transactionRowDebitPrefix: TranslationKey = "transaction.row.debit.prefix"
    static let transactionRowCreditPrefix: TranslationKey = "transaction.row.credit.prefix"

    static let transactionFilterAll: TranslationKey = "transaction.filter.all"
    static let transactionFilterDebit: TranslationKey = "transaction.filter.debit"
    static let transactionFilterCredit: TranslationKey = "transaction.filter.credit"
}
