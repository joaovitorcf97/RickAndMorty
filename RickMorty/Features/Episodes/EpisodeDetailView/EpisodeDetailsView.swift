//
//  EpisodeDetailsView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct EpisodeDetailsView: View {
    let episode: EpisodeResult
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(episode.name)
                    .font(.largeTitle)
                    .bold()
                
                Text("Air Date: \(episode.airDate)")
                    .font(.title2)
                
                Text("Episode: \(episode.episode)")
                    .font(.title3)
                
                Divider()
                
                Text("Characters:")
                    .font(.headline)
                
                ForEach(episode.characters, id: \.self) { character in
                    Text(character)
                        .foregroundStyle(.blue)
                }
                
                Divider()
                
                Text("Created at: \(episode.created)")
                    .font(.footnote)
                    .foregroundStyle(.gray)
                
            }
            .padding()
        }
    }
}

#Preview {
    EpisodeDetailsView(episode: EpisodeResult(id: 0, name: "Teste", airDate: "Teste", episode: "Teste", characters: ["Teste"], url: "Teste", created: "Teste"))
}
