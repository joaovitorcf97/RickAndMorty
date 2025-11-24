//
//  LocationsView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct LocationsView: View {
    @StateObject var viewModel = LocationViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.locationsResult) { location in
                VStack(alignment: .leading, spacing: 8) {
                    Text(location.name)
                        .font(.headline)
                    Text("Type: \(location.type)")
                        .font(.subheadline)
                    Text("Dimension: \(location.dimension)")
                        .font(.subheadline)
                }
                
            }
            .navigationTitle("Localizações")
        }
        .onAppear {
            viewModel.loadData()
        }
    }
}

#Preview {
    LocationsView()
}
