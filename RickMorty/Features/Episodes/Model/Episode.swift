//
//  Episode.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation

// MARK: - Welcome
struct EpisodeModel: Codable {
    let info: Info
    let results: [EpisodeResult]
}

// MARK: - Result
struct EpisodeResult: Codable, Identifiable {
    let id: Int
    let name, airDate, episode: String
    let characters: [String]
    let url: String
    let created: String
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case airDate = "air_date"
        case episode, characters, url, created
    }
}
