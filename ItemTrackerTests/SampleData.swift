//
//  SampleData.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation
@testable import ItemTracker

enum SampleData {
    
    static var items: [Item] {
        let formatter = ISO8601DateFormatter()
        
        return [
            Item(
                id: "C301",
                title: "Project Plannings",
                status: .in_progress,
                detail: "Define project milestones. Assign tasks to team members. Estimate development timeline",
                updatedAt: formatter.date(from: "2026-02-16T08:20:00Z")!
            ),
            Item(
                id: "C302",
                title: "School Fee Payment",
                status: .new,
                detail: "Login to school portal. Verify pending balance. Complete payment via UPI",
                updatedAt: formatter.date(from: "2026-02-14T17:10:00Z")!
            ),
            Item(
                id: "C303",
                title: "Evening Walk",
                status: .done,
                detail: "Walk for 40 minutes. Track steps in fitness app. Do light stretching after walk",
                updatedAt: formatter.date(from: "2026-02-13T19:45:00Z")!
            )
        ]
    }
}
