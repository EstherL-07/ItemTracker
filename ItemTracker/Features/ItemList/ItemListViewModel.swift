//
//  ItemListViewModel.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

@MainActor
final class ItemListViewModel: ObservableObject {
    
    enum State: Equatable {
        case loading
        case loaded
        case empty
        case error(String)
    }
    
    @Published var state: State = .loading    
    private let repository: ItemRepositoryProtocol
    
    init(repository: ItemRepositoryProtocol) {
        self.repository = repository
    }
    
    func load() async {
        state = .loading
        do {
            try await repository.sync()
            state = .loaded
        } catch {
            state = .error(error.localizedDescription)
        }
    }
    
    func sync() async {
        do {
            try await repository.sync()
        } catch {
            state = .error(error.localizedDescription)
        }
    }

}

extension ItemListViewModel {    
    static var preview: ItemListViewModel {
        ItemListViewModel(
            repository: MockRepository()
        )
    }
}
