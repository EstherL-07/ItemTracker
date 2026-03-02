//
//  Item.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

struct Item: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let status: Status
    let detail: String
    let updatedAt: Date
    
    enum Status: String, Codable {
        case new
        case in_progress
        case done
        case cancelled
    }
}
