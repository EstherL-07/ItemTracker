//
//  ItemListView.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import SwiftUI
import CoreData

struct ItemListView: View {
    
    @Environment(\.managedObjectContext)
    private var context

    @FetchRequest(
        sortDescriptors: [
            NSSortDescriptor(keyPath: \CDItem.updatedAt,
                             ascending: false)
        ],
        animation: .default
    )
    private var items: FetchedResults<CDItem>
    
    @ObservedObject var viewModel: ItemListViewModel
    
    @State private var showJSONEditor = false
    
    @EnvironmentObject var network: NetworkMonitor
    @State private var showToast = false
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Group {
                    if items.isEmpty {
                        emptyView
                    } else {
                        List {
                            ForEach(items) { item in
                                NavigationLink(value: item) {
                                    rowView(item)
                                }
                            }
                        }
                        .refreshable {
                            await viewModel.sync()
                        }
                    }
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
            .navigationTitle("Items")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Explore JSON") {
                        showJSONEditor = true
                    }
                }
            }
            
            .navigationDestination(for: CDItem.self) { item in
                ItemDetailView(item: item)
            }
            
            .sheet(isPresented: $showJSONEditor) {
                JSONEditorView(viewModel: viewModel)
            }
            
            .task {
                await viewModel.load()
            }
        }
    }
    
    // MARK: - Row
    private func rowView(_ item: CDItem) -> some View {
        VStack(alignment: .leading) {
            Text(item.title ?? "")
                .font(.headline)
            
            Text(item.status ?? "")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
    }
    
    // MARK: - Empty State
    private var emptyView: some View {
        VStack {
            Spacer()
            Text("No Data Available")
                .font(.headline)
                .foregroundColor(.gray)
            Spacer()
        }
    }
}

struct ItemListView_Previews: PreviewProvider {
    static var previews: some View {
        ItemListView(viewModel: .preview)
            .environmentObject(NetworkMonitor()) 
    }
}
