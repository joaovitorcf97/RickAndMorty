//
//  Services.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation

class Service {
    // MARK: - Home
    func getHomeData(completion: @escaping (Result<HomeModel, Error>) -> Void) {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character") else { return }
        
        let request = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else { return }
            
            do {
                let jsonDecoder = JSONDecoder()
                let result = try jsonDecoder.decode(HomeModel.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(error))
            }
        }
        .resume()
    }
    
    // MARK: Episodes
    func getEpisodes(completion: @escaping (Result<EpisodeModel, Error>) -> Void) {
        guard let url = URL(string: "https://rickandmortyapi.com/api/episode") else { return }
        
        let request = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else { return }
            
            do {
                let jsonDecoder = JSONDecoder()
                let result = try jsonDecoder.decode(EpisodeModel.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(error))
            }
        }
        .resume()
    }
    
    // MARK: Locations
    func getLocations(completion: @escaping (Result<LocationModel, Error>) -> Void) {
        guard let url = URL(string: "https://rickandmortyapi.com/api/location") else { return }
        
        let request = URLRequest(url: url)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data else { return }
            
            do {
                let jsonDecoder = JSONDecoder()
                let result = try jsonDecoder.decode(LocationModel.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(error))
            }
        }
        .resume()
    }
}
