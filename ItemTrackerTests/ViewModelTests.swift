//
//  ViewModelTests.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
import XCTest
import CoreData
import Combine
@testable import ItemTracker

@MainActor
final class ViewModelTests: XCTestCase {
    func testLoadingToLoadedState() async {
        let mock = MockAPIClient()
        mock.items = SampleData.items
        
        let persistence = PersistenceController(inMemory: true)
        let repo = ItemRepository(apiClient: mock,
                                  container: persistence.container)
        
        let vm = ItemListViewModel(repository: repo)
        
        await vm.load()
        
        XCTAssertEqual(vm.state, .loaded)
    }
}
