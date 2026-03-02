//
//  ItemRepository.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
import CoreData

actor ItemRepository {
    
    private let apiClient: APIClientProtocol
    private let container: NSPersistentContainer
    
    init(apiClient: APIClientProtocol,
         container: NSPersistentContainer) {
        self.apiClient = apiClient
        self.container = container
    }
    
    func sync() async throws {
        let items = try await apiClient.fetchItems()
        try await performBatchUpsert(items)
    }
    
    private func performBatchUpsert(_ items: [Item]) async throws {
        
        let context = container.newBackgroundContext()
        context.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        
        try await context.perform {
            
            //Create Set of incoming IDs from JSON
            let incomingIDs = Set(items.map { $0.id })
            
            // Fetch all existing Core Data items
            let fetchRequest: NSFetchRequest<CDItem> = CDItem.fetchRequest()
            let existingItems = try context.fetch(fetchRequest)
            
            //Delete items not present in JSON
            for existing in existingItems {
                if let id = existing.id, !incomingIDs.contains(id) {
                    context.delete(existing)
                }
            }
            
            //Insert or Update items from JSON
            for item in items {
                let request: NSFetchRequest<CDItem> = CDItem.fetchRequest()
                request.predicate = NSPredicate(format: "id == %@", item.id)
                request.fetchLimit = 1
                
                let existing = try context.fetch(request).first
                
                if let existing {
                    if existing.updatedAt ?? .distantPast < item.updatedAt {
                        self.update(existing, with: item)
                    }
                } else {
                    let entity = CDItem(context: context)
                    self.update(entity, with: item)
                }
            }
            
            // Save changes
            if context.hasChanges {
                try context.save()
            }
        }
    }
    
    private func update(_ entity: CDItem, with item: Item) {
        entity.id = item.id
        entity.title = item.title
        entity.status = item.status.rawValue
        entity.detail = item.detail
        entity.updatedAt = item.updatedAt
    }
}

extension ItemRepository: ItemRepositoryProtocol {
    func load() async {}
}
