//
//  ContentView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = HomeViewModel()
    @Namespace var namespace
    
    var columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            if viewModel.isLoading {
                ProgressView()
            } else {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 24) {
                        ForEach(viewModel.homeResults, id: \.self) { data in
                            
                            NavigationLink(value: data) {
                                VStack(alignment: .leading, spacing: 16) {
                                    AsyncImage(url: URL(string: data.image)) { image in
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
                                    .matchedGeometryEffect(id: data.id, in: namespace, isSource: viewModel.selectedCharacterID != data.id)
                                    .aspectRatio(1.0, contentMode: .fit)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .clipped()
                                    
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(data.name)
                                            .font(.headline)
                                        
                                        HStack(spacing: 4) {
                                            Text(data.status)
                                                .font(.subheadline)
                                                .foregroundStyle(data.status == "Alive" ? .green : .red)
                                            
                                            Text("-")
                                                .font(.subheadline)
                                                .foregroundStyle(.gray)
                                            
                                            Text(data.species)
                                                .font(.subheadline)
                                                .foregroundStyle(.secondary)
                                        }
                                        
                                    }
                                }
                                .frame(maxHeight: .infinity, alignment: .top)
                            }
                        }
                        
                    }
                }
                .padding()
                .scrollIndicators(.hidden)
                .navigationTitle("Personagens")
                .navigationDestination(for: ResultData.self) { character in
                    HomeDetailView(character: character, namespace: namespace)
                        .onAppear {
                            viewModel.selectedCharacterID = character.id
                        }
                        .onDisappear {
                            viewModel.selectedCharacterID = nil
                        }
                }
                
            }
        }.onAppear {
            viewModel.loadData()
        }
    }
}

#Preview {
    HomeView()
}
