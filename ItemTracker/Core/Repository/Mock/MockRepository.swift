//
//  MockRepository.swift
//  ItemTracker
//
//  Created by Admin on 27/02/26.
//

import Foundation

protocol ItemRepositoryProtocol {
    func sync() async throws
    func load() async
}

final class MockRepository: ItemRepositoryProtocol {
    
    func sync() async throws { }
    
    func load() async { }
}
