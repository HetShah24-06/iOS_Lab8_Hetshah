//
//  ContentView.swift
//  lab8_hetShah
//
//  Created by Het Shah on 2025-08-15.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = DataViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.items) { item in
                VStack(alignment: .leading, spacing: 8) {
                    AsyncImage(url: item.url) { image in
                        image.resizable()
                             .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(maxHeight: 250)
                    .cornerRadius(8)

                    Text(item.title)
                        .font(.headline)
                    Text(item.explanation)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(4)
                }
                .padding(.vertical, 6)
            }
            .navigationTitle("NASA APOD")
            .task {
                await viewModel.fetchData()
            }
        }
    }
}
