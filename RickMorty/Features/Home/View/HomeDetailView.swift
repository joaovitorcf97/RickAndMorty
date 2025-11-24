//
//  HomeDetailView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct HomeDetailView: View {
    var character: ResultData
    var namespace: Namespace.ID
    
    var body: some View {
        // Use uma VStack como contêiner principal, não o ScrollView
        VStack(alignment: .leading, spacing: 0) {
            
            // 1. A IMAGEM (Elemento da Animação)
            // Ela agora fica FORA da rolagem
            AsyncImage(url: URL(string: character.image)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Rectangle()
                    .foregroundStyle(.gray.opacity(0.1))
                    .overlay {
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.gray)
                    }
            }
            .frame(maxHeight: 440) // Dê a ela uma altura fixa
            .clipped()
            .matchedGeometryEffect(id: character.id, in: namespace, isSource: true) // O modificador vem antes de .frame()
            
            // 2. O CONTEÚDO DE TEXTO (Dentro do ScrollView)
            // Apenas o texto abaixo da imagem precisa rolar
            ScrollView {
                VStack(alignment: .leading, spacing: 16) { // Adicionei um spacing
                    Text(character.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text(character.status)
                        .font(.headline)
                        .foregroundStyle(character.status == "Alive" ? .green : .red)
                    
                    Text(character.species)
                        .font(.subheadline)
                    
                    Text(character.origin.name)
                        .font(.subheadline)
                    
                    Text(character.gender)
                        .font(.subheadline)
                    
                    Text("\(character.episode.count) episodios")
                        .font(.subheadline)
                }
                .padding() // Mova o padding para dentro do ScrollView
            }
        }
        .ignoresSafeArea(edges: .top) // Faz a imagem ir até o topo
        .navigationBarTitleDisplayMode(.inline) // Opcional, para não ter um título grande competindo com a imagem
    }
}

extension ResultData {
    static var mock: ResultData {
        return ResultData(
            id: 1,
            name: "Morty Smith (Mock)",
            status: "Alive",
            species: "Human",
            type: "", // Preencha com o que for necessário
            gender: "Male",
            origin: Origin(name: "Earth (C-137)"),
            image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
            episode: ["https://rickandmortyapi.com/api/episode/1"],
            url: "https://rickandmortyapi.com/api/character/2",
            created: "2017-11-04T18:50:21.651Z"
        )
    }
}

#Preview {
    @Previewable @Namespace var namespace
    HomeDetailView(character: .mock, namespace: namespace)
}
