//
//  APIClient.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

final class APIClient: APIClientProtocol {
    
    func fetchItems() async throws -> [Item] {
        
        let url = JSONFileManager.documentsURL
        
        let data = try Data(contentsOf: url)
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        return try decoder.decode([Item].self, from: data)
    }
}
