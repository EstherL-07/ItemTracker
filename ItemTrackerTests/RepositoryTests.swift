//
//  RepositoryTests.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
import XCTest
import CoreData
@testable import ItemTracker

final class RepositoryTests: XCTestCase {
    func testInsertItems() async throws {
        let persistence = PersistenceController(inMemory: true)
        let mock = MockAPIClient()
        
        mock.items = SampleData.items
        
        let repo = ItemRepository(apiClient: mock,
                                  container: persistence.container)
        
        try await repo.sync()
        
        let context = persistence.container.viewContext
        let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
        
        let results = try context.fetch(request)
        XCTAssertEqual(results.count, 3)
    }
}
