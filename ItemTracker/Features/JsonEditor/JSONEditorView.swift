//
//  JSONEditorView.swift
//  ItemTracker
//
//  Created by Admin on 27/02/26.
//

import SwiftUI

struct JSONEditorView: View {
    
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: ItemListViewModel
    
    @State private var jsonText: String = ""
    @State private var isSaving = false
    
    var body: some View {
        NavigationStack {
            TextEditor(text: $jsonText)
                .padding()
                .onAppear {
                    jsonText = JSONFileManager.readJSON() ?? ""
                }
                .navigationTitle("Edit JSON")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Cancel") {
                            dismiss()
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Save") {
                            saveAndSync()
                        }
                        .disabled(isSaving)
                    }
                }
        }
    }
    
    private func saveAndSync() {
            isSaving = true
            
            JSONFileManager.writeJSON(jsonText)
            
            Task {
                await viewModel.sync() 
                isSaving = false
                dismiss()
            }
        }
}

struct JSONEditorView_Previews: PreviewProvider {
    static var previews: some View {
        JSONEditorView(viewModel: .preview)
    }
}
