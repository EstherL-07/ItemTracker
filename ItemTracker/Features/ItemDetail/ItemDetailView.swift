//
//  ItemDetailView.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import SwiftUI
import CoreData

struct ItemDetailView: View {
    
    @ObservedObject var item: CDItem
    
    @EnvironmentObject var network: NetworkMonitor
    @State private var showToast = false
    
    var body: some View {
        ZStack(alignment: .top) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Title
                    Text(item.title ?? "Untitled")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    // Status Badge
                    HStack {
                        Text(statusText)
                            .font(.subheadline)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(statusColor.opacity(0.15))
                            .foregroundColor(statusColor)
                            .clipShape(Capsule())
                        
                        Spacer()
                    }
                    
                    Divider()
                    
                    // Detail Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Details")
                            .font(.headline)
                        
                        Text(item.detail ?? "No details available.")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    
                    Divider()
                    
                    // Metadata Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Last Updated")
                            .font(.headline)
                        
                        Text(formattedDate)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            
            if showToast {
                ToastView(message: "No Internet")
                    .transition(.move(edge: .top))
            }
        }
        .overlay(alignment: .top) {
            NetworkStatusLine()
        }
        .onChange(of: network.isConnected) { isConnected in
            if !isConnected {
                showToast = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    showToast = false
                }
            }
        }
        .navigationTitle("Item Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Helpers

private extension ItemDetailView {
    
    var statusText: String {
        item.status?.replacingOccurrences(of: "_", with: " ").capitalized ?? "Unknown"
    }
    
    var statusColor: Color {
        switch item.status {
        case "new":
            return .blue
        case "in_progress":
            return .orange
        case "done":
            return .green
        case "cancelled":
            return .red
        default:
            return .gray
        }
    }
    
    var formattedDate: String {
        guard let date = item.updatedAt else { return "N/A" }
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        
        return formatter.string(from: date)
    }
}
