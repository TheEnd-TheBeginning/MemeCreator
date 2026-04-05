//
//  LoadableImage.swift
//  MemeCreator
//
//  Created by Александра Савичева on 05.04.2026.
//

import SwiftUI

struct LoadableImage: View {
    var imageMetadata: Panda
    
    var body: some View {
        AsyncImage(url: imageMetadata.imageUrl) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .shadow(radius: 5)
                    .accessibilityHidden(false)
                    .accessibilityLabel(Text(imageMetadata.description))
            } else if phase.error != nil {
                VStack {
                    Image("pandaplaceholder")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: 300)
                    
                    Text("The pandas were all busy.")
                        .font(.title2)
                    
                    Text("Please try again.")
                        .font(.title3)
                }
            } else {
                ProgressView()
            }
        }
    }
}

#Preview {
    LoadableImage(imageMetadata: Panda.defaultPanda)
}
