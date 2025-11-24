//
//  EpisodeViewModel.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation
import Combine

class EpisodeViewModel: ObservableObject {
    private var service = Service()
    @Published var episodeResult: [EpisodeResult] = []
    
    func loadData() {
        service.getEpisodes { result in
            switch result {
            case .success(let success):
                DispatchQueue.main.async {
                    self.episodeResult = success.results
                }
            case .failure(let failure):
                print(failure)
            }
        }
    }
}
