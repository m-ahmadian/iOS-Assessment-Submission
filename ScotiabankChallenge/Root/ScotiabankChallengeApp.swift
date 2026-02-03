//
//  ScotiabankChallengeApp.swift
//  ScotiabankChallenge
//
//  Created by Mehrdad Behrouz Ahmadian on 2026-01-31.
//

import SwiftUI

@main
struct ScotiabankChallengeApp: App {
    var body: some Scene {
        WindowGroup {
            TransactionListView(viewModel: TransactionListViewModel())
        }
    }
}
