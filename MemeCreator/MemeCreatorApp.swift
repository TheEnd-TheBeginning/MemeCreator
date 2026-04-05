//
//  MemeCreatorApp.swift
//  MemeCreator
//
//  Created by Александра Савичева on 05.04.2026.
//

import SwiftUI

@main
struct MemeCreatorApp: App {
    private var fetcher = PandaCollectionFetcher()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(fetcher)
        }
    }
}
