# ItemTracker

> An iOS app that fetches a collection of items from a source, displays a list and a detail screen, supports offline caching, and gracefully handles loading, error, and empty states. The app also processes ongoing updates to the dataset to simulate real-time changes.

---

## Features

### List Screen
- Displays items sorted by `updatedAt`
- Pull-to-refresh triggers re-sync
- Handles loading, empty, and error states
- Navigation to detail screen
- Internet connectivity indicator

### Detail Screen
- Displays full item information
- Network status indicator

### Editable JSON Dataset
- Accessible via **Explore JSON**
- Allows dataset modification
- On Save:
  - JSON file updated
  - Sync triggered automatically
  - UI refreshes live

###  Network Monitoring
- Implemented using `NWPathMonitor`
- 🟢 Green Indicator → Internet Available
- 🔴 Red Indicator → Internet Unavailable
- Toast message: “No Internet”

---

# Architecture

ItemTracker follows **Clean Architecture principles** for maintainability and scalability.

Presentation Layer (SwiftUI Views)
↓
ViewModel Layer (ObservableObject - MVVM)
↓
Repository Layer (Protocol Abstraction)
↓
Persistence Layer (Core Data + JSON Source)


---

## Architectural Decisions

- MVVM Pattern
- Repository Pattern
- Protocol-Oriented Design
- Dependency Injection
- Async/Await Concurrency
- Background Core Data Writes
- EnvironmentObject for global state
- Preview-safe MockRepository

---

# Synchronization

### Sync Workflow

1. Load JSON dataset
2. Create set of incoming IDs
3. Fetch existing Core Data records
4. Delete stale records
5. Insert new records
6. Update modified records
7. Save background context

# Testing Strategy

Repository depends on ItemRepositoryProtocol

MockRepository used for previews and testing

ViewModel is testable via dependency injection

No direct Core Data dependency in UI layer

Business logic isolated from presentation

Suggested Test Coverage

Repository sync logic

JSON parsing validation

ViewModel state transitions

Empty and error state handling

# Future Improvements

Full Unit & UI Test Suite

JSON Schema validation

Diff-based optimization for large datasets

Remote API integration

Pagination support

# Tech Stack

| Layer                | Technology                |
| -------------------- | ------------------------- |
| Language             | Swift 5                   |
| UI                   | SwiftUI                   |
| Persistence          | Core Data                 |
| Concurrency          | Async/Await               |
| Networking           | NWPathMonitor             |
| Architecture         | MVVM + Clean Architecture |
| Dependency Injection | Protocol-based            |


# Merge Policy

```swift
NSMergeByPropertyObjectTrumpMergePolicy
