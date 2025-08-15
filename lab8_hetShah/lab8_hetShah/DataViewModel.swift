//
//  DataViewModel.swift
//  lab8_hetShah
//
//  Created by Het Shah on 2025-08-15.
//

import SwiftUI

@MainActor
class DataViewModel: ObservableObject {
    @Published var items: [DataModel] = []

    func fetchData() async {
        guard let url = URL(string: "https://api.nasa.gov/planetary/apod?api_key=MGojyLqvYTs0vVRYAwfaQJq7yf4sFU3LhiM7TaYX&count=10") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode([DataModel].self, from: data)
            self.items = decoded
        } catch {
            print("Error fetching NASA APOD:", error)
        }
    }
}
