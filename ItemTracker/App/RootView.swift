//
//  RootView.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import SwiftUI

struct RootView: View {

    @StateObject private var viewModel = AppDependencyContainer.shared.viewModel
    @StateObject private var networkMonitor = NetworkMonitor()

    var body: some View {
        if isRunningTests {
            EmptyView()
        } else {
            ItemListView(viewModel: viewModel)
                .environment(\.managedObjectContext,
                              AppDependencyContainer.shared
                    .persistenceController
                    .container
                    .viewContext)
                .environmentObject(networkMonitor)
        }
    }
    
    private var isRunningTests: Bool {
        ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView()
    }
}
