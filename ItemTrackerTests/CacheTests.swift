//
//  CacheTests.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
import XCTest
import CoreData
@testable import ItemTracker

final class CacheTests: XCTestCase {
    
    private var persistence: PersistenceController!
    private var mockAPI: MockAPIClient!
    private var repository: ItemRepository!
    
    override func setUp() {
        super.setUp()
        persistence = PersistenceController(inMemory: true)
        mockAPI = MockAPIClient()
        repository = ItemRepository(
            apiClient: mockAPI,
            container: persistence.container
        )
    }
    
    override func tearDown() {
        persistence = nil
        mockAPI = nil
        repository = nil
        super.tearDown()
    }
    
    // MARK: - Save & Load
    
    func testDataPersistsAfterSync() async throws {
        
        mockAPI.items = SampleData.items

        try await repository.sync()
        
        let context = persistence.container.viewContext
        let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
        
        let results = try context.fetch(request)
        
        XCTAssertEqual(results.count, 3)
        XCTAssertEqual(results.first?.title, "Project Planning")
    }
    
    // MARK: - Offline Returns Cached
    
    func testOfflineReturnsCachedData() async throws {
        
        mockAPI.items = SampleData.items
        try await repository.sync()
        
        // Simulate network failure
        mockAPI.shouldThrow = true
        
        // Sync again should not crash
        try? await repository.sync()
        
        let context = persistence.container.viewContext
        let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
        
        let results = try context.fetch(request)
        
        XCTAssertEqual(results.count, 3)
    }
    
    // MARK: - Merge Only If Newer
    
    func testMergeUpdatesOnlyIfNewer() async throws {
        
        mockAPI.items = SampleData.items
        try await repository.sync()
        
        // Create updated version with newer date
        var updatedItems = SampleData.items
        updatedItems[0] = Item(
            id: "A123",
            title: "Buy groceries UPDATED",
            status: .done,
            detail: "Milk, Bread, Fruits",
            updatedAt: ISO8601DateFormatter().date(from: "2026-01-22T12:00:00Z")!
        )
        
        mockAPI.items = updatedItems
        try await repository.sync()
        
        let context = persistence.container.viewContext
        let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", "A123")
        
        let result = try context.fetch(request).first
        
        XCTAssertEqual(result?.title, "Buy groceries UPDATED")
        XCTAssertEqual(result?.status, "done")
    }
    
    // MARK: - Older Data Should NOT Overwrite
    
    func testOlderDataDoesNotOverwriteNewer() async throws {
        
        mockAPI.items = SampleData.items
        try await repository.sync()
        
        // Try to overwrite with older timestamp
        var olderItems = SampleData.items
        olderItems[0] = Item(
            id: "A123",
            title: "OLD TITLE",
            status: .cancelled,
            detail: "Old detail",
            updatedAt: ISO8601DateFormatter().date(from: "2026-01-01T10:00:00Z")!
        )
        
        mockAPI.items = olderItems
        try await repository.sync()
        
        let context = persistence.container.viewContext
        let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", "A123")
        
        let result = try context.fetch(request).first
        
        XCTAssertNotEqual(result?.title, "OLD TITLE")
    }
}
