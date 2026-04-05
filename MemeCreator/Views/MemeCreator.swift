//
//  MemeCreator.swift
//  MemeCreator
//
//  Created by Александра Савичева on 05.04.2026.
//

import SwiftUI

struct MemeCreator: View {
    @Environment(PandaCollectionFetcher.self) private var fetcher
    
    @State private var memeText: String = ""
    @State private var textSize = 60.0
    @State private var textColor: Color = .white
    
    @FocusState private var isFocused: Bool
    
    var body: some View {
        VStack {
            Spacer()
            
            LoadableImage(imageMetadata: fetcher.currentPanda)
                .overlay(alignment: .bottom) {
                    TextField(
                        "Meme Text",
                        text: $memeText,
                        prompt: Text("")
                    )
                    .focused($isFocused)
                    .font(.system(size: textSize, weight: .heavy))
                    .shadow(radius: 10)
                    .foregroundStyle(textColor)
                    .border(.white, width: 5)
                    .padding()
                    .multilineTextAlignment(.center)
                }
                .frame(minHeight: 150)
            
            Spacer()
        }
        .task {
            try? await fetcher.fetchData()
        }
    }
}

#Preview {
    MemeCreator()
        .environment(PandaCollectionFetcher())
}
