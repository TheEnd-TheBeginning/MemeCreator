//
//  Panda.swift
//  MemeCreator
//
//  Created by Александра Савичева on 05.04.2026.
//

import Foundation

struct Panda: Codable {
    var description: String
    var imageUrl: URL?
    
    static let defaultPanda = Panda(
        description: "Cute Panda",
//        imageUrl: URL(string: "https://assets.devpubs.apple.com/playgrounds/_assets/pandas/pandaBuggingOut.jpg")
        imageUrl: URL(string: "https://playgrounds-cdn.apple.com/assets/pandas/pandaBuggingOut.jpg")
    )
}

struct PandaCollection: Codable {
    var sample: [Panda]
}
