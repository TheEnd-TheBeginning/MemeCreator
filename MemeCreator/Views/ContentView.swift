//
//  ContentView.swift
//  MemeCreator
//
//  Created by Александра Савичева on 05.04.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        MemeCreator()
    }
}

#Preview {
    ContentView()
        .environment(PandaCollectionFetcher())
}
