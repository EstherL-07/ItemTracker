//
//  JSONFileManager.swift
//  ItemTracker
//
//  Created by Admin on 26/02/26.
//

import Foundation

final class JSONFileManager {
    
    static let fileName = "Item.json"
    
    static var documentsURL: URL {
        FileManager.default.urls(for: .documentDirectory,
                                 in: .userDomainMask)[0]
            .appendingPathComponent(fileName)
    }
        
    static func readJSON() -> String? {
        try? String(contentsOf: documentsURL)
    }
       
    static func writeJSON(_ text: String) {
        try? text.write(to: documentsURL,
                        atomically: true,
                        encoding: .utf8)
    }
    
    static func copyIfNeeded() {
        
        let fileManager = FileManager.default
        let documentsURL = fileManager
            .urls(for: .documentDirectory,
                  in: .userDomainMask)
            .first!
            .appendingPathComponent("Item.json")
        
        if fileManager.fileExists(atPath: documentsURL.path) {
            try? fileManager.removeItem(at: documentsURL)
        }
        
        if let bundleURL = Bundle.main
            .url(forResource: "Item",
                 withExtension: "json") {
            
            do {
                try fileManager.copyItem(at: bundleURL,
                                         to: documentsURL)
                print("Fresh JSON copied")
            } catch {
                print("Copy failed:", error)
            }
        }
        
        print("Documents Path:")
        print(documentsURL.path)
    }
}
