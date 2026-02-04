# Scotiabank iOS Challenge

A SwiftUI-based iOS application built as a transactions browsing experience, focusing on clean architecture, modern Swift concurrency, and polished UI patterns.

---

## Key Features

- **Transactions List**
  - Displays a list of transactions grouped by date
  - Supports filtering by All / Debit / Credit
- **Search**
  - Modal search experience with live filtering
  - Empty state when no results match
- **Transaction Details**
  - Detailed transaction view with amount, account info, and contextual tips
  - Persistent primary action pinned to the bottom
- **Formatting**
  - Currency formatting (CAD)
  - Date formatting for section headers
  - Debit/Credit sign handling

---

## Architecture

- **SwiftUI + MVVM**
- Clear separation of concerns:
  - Views → UI composition
  - ViewModels → state & async loading
  - Repositories → data access
  - Models → domain entities
- Dependency Injection via protocols for testability

---

## Networking

- Uses Swift Concurrency (async/await)
- Repository pattern:
    - TransactionsRepositoryProtocol
    - Local JSON-backed implementation
- Shared, reusable formatters:
    - Currency formatter
    - Date formatter
- Custom error handling for repository failures
---

## UI & UX

- Fully SwiftUI
- Supports Light & Dark Mode
- Uses:
    - Semantic colors
    - System typography
    - Reusable spacing & radius tokens
- Smooth animations for expandable UI elements

---

## Testing

- TransactionListViewModelTests
- TransactionsRepositoryTests

---

## Project Structure

Feature-based organization:
- TransactionList
- TransactionDetail
- TransactionSearch
- Shared UI Components
- Models & Formatters
- Repository & ViewModel

---

## Future Improvements

- Remote API integration
- Pagination & infinite scrolling
- Multi-currency support with formatter caching
- UI tests (XCUITest) and snapshot tests
- DI library adoption (e.g., Factory by Michael Long)
- Broader protocol abstractions for modularity and testing
- Accessibility improvements
- Error & empty-state enhancements

---

**Author:** Mehrdad Behrouz Ahmadian  
**Tech:** SwiftUI · Swift Concurrency · MVVM · Swift Testing


