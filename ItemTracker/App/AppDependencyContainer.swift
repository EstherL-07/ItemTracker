//
//  AppDependencyContainer.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
import CoreData

@MainActor
final class AppDependencyContainer {
    
    static let shared = AppDependencyContainer()
    
    let persistenceController: PersistenceController
    let apiClient: APIClient
    let repository: ItemRepository
    let viewModel: ItemListViewModel
    
    private init() {
        JSONFileManager.copyIfNeeded()
        persistenceController = PersistenceController.shared
        apiClient = APIClient()
        
        repository = ItemRepository(
            apiClient: apiClient,
            container: persistenceController.container
        )
        
        viewModel = ItemListViewModel(repository: repository)
    }
}
