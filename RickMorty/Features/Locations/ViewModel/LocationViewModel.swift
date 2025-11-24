//
//  LocationViewModel.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import Foundation
import Combine

class LocationViewModel: ObservableObject {
    private var service = Service()
    @Published var locationsResult: [LocationResult] = []
    
    func loadData() {
        service.getLocations { result in
            switch result {
            case .success(let success):
                DispatchQueue.main.async {
                    self.locationsResult = success.results
                }
            case .failure(let failure):
                print(failure)
            }
        }
    }
}
