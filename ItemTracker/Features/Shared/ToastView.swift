//
//  ToastView.swift
//  ItemTracker
//
//  Created by Admin on 27/02/26.
//

import SwiftUI

struct ToastView: View {
    
    let message: String
    
    var body: some View {
        Text(message)
            .padding()
            .background(Color.black.opacity(0.8))
            .foregroundColor(.white)
            .cornerRadius(10)
            .padding(.top, 50)
    }
}

struct ToastView_Previews: PreviewProvider {
    static var previews: some View {
        ToastView(message: "")
    }
}
