//
//  Character.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation

// MARK: - Welcome
struct HomeModel: Codable {
    let info: Info
    let results: [ResultData]
}

// MARK: - Info
struct Info: Codable {
    let count, pages: Int
    let next: String
    let prev: String?
}

// MARK: - Result
struct ResultData: Codable, Hashable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: Origin
    let image: String
    let episode: [String]
    let url: String
    let created: String
}

// MARK: - Origin
struct Origin: Codable, Hashable {
    let name: String
}
