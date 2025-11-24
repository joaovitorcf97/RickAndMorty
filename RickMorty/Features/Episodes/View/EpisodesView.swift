//
//  EpisodesView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct EpisodesView: View {
    @StateObject var viewModel = EpisodeViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.episodeResult) { episode in
                NavigationLink(destination: EpisodeDetailsView(episode: episode)) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(episode.name)
                            .font(.headline)
                        Text("Air Date: \(episode.airDate)")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                        Text("Episode: \(episode.episode)")
                            .font(.subheadline)
                            .foregroundStyle(.gray)
                    }
                }
                
            }
        }
        .navigationTitle("Episódeos")
        .onAppear {
            viewModel.loadData()
        }
    }
}

#Preview {
    EpisodesView()
}
