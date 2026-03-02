//
//  APIClientProtocol.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

protocol APIClientProtocol {
    func fetchItems() async throws -> [Item]
}
