//
//  MockAPIClient.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
@testable import ItemTracker

final class MockAPIClient: APIClientProtocol {
    var items: [Item] = []
    var shouldThrow = false
    
    func fetchItems() async throws -> [Item] {
        if shouldThrow {
            throw URLError(.badServerResponse)
        }
        return items
    }
}
