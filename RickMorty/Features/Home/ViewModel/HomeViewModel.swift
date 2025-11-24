//
//  HomeViewModel.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation
import Combine


class HomeViewModel: ObservableObject {
    private var service = Service()
    @Published var homeResults: [ResultData] = []
    @Published var isLoading: Bool = false
    @Published var selectedCharacterID: Int? = nil
    
    func loadData() {
        self.isLoading = true
        
        service.getHomeData { result in
            switch result {
            case .success(let success):
                print("Aqui 01")
                DispatchQueue.main.async {
                    self.homeResults = success.results
                    self.isLoading = false
                }
            case .failure(let failure):
                print("Aqui 02")
                DispatchQueue.main.async {
                    self.isLoading = false
                }
                
                print(failure)
            }
        }
        
    }
}
