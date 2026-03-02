//
//  PollingService.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

final class PollingService {
    
    private var task: Task<Void, Never>?
    
    func start(action: @escaping @Sendable () async -> Void) {
        task = Task {
            while !Task.isCancelled {
                try? await Task.sleep(nanoseconds: 10_000_000_000)
                await action()
            }
        }
    }
    
    func stop() {
        task?.cancel()
    }
}
