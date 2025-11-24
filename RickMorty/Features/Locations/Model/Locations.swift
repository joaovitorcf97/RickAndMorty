//
//  Locations.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation

// MARK: - Welcome
struct LocationModel: Codable {
    let info: Info
    let results: [LocationResult]
}

// MARK: - Result
struct LocationResult: Codable, Identifiable {
    let id: Int
    let name, type, dimension: String
    let residents: [String]
    let url: String
    let created: String
}
