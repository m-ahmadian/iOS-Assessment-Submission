//
//  String+Localization.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-02-03.
//

import Foundation

extension String {
    static func localized(_ key: TranslationKey) -> String {
        Bundle.main.localizedString(forKey: key.key, value: key.key, table: "Translations-en-CA")
    }
}
