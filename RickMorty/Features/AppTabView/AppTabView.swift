//
//  AppTabView.swift
//  RickMorty
//
//  Created by João Vitor on 01/11/25.
//

import SwiftUI

struct AppTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            LocationsView()
                .tabItem {
                    Label("Localizações", systemImage: "map")
                }
            
            EpisodesView()
                .tabItem {
                    Label("Episódios", systemImage: "rectangle.stack")
                }
        }
        .tint(.purple)
    }
}

#Preview {
    AppTabView()
}
