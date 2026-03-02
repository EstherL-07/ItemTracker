//
//  NetworkStatusLine.swift
//  ItemTracker
//
//  Created by Admin on 27/02/26.
//

import SwiftUI

struct NetworkStatusLine: View {
    
    @EnvironmentObject var network: NetworkMonitor
    
    var body: some View {
        Rectangle()
            .fill(network.isConnected ? Color.green : Color.red)
            .frame(height: 3)
            .animation(.easeInOut, value: network.isConnected)
    }
}

struct NetworkStatusLine_Previews: PreviewProvider {
    static var previews: some View {
        NetworkStatusLine()
    }
}
