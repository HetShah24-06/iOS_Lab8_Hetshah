//
//  DataModel.swift
//  lab8_hetShah
//
//  Created by Het Shah on 2025-08-15.
//

import Foundation

struct DataModel: Identifiable, Codable {
    let id = UUID()
    let title: String
    let explanation: String
    let url: URL
    
    enum CodingKeys: String, CodingKey {
        case title
        case explanation
        case url
    }
}
