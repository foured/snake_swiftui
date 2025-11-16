//
//  PlayerModel.swift
//  Snake
//
//  Created by Иван Топоров on 13.11.2025.
//

import SwiftUI

import SwiftUI

import SwiftUI

struct PlayerModel: Identifiable, Codable {
    let id: UUID = UUID()
    var index: Int
    var position: Int
    var colorCodable: ColorCodable
    
    var color: Color {
        colorCodable.color
    }
    
    enum CodingKeys: CodingKey {
        case index, position, colorCodable
    }
    
    init(index: Int, position: Int, color: Color) {
        self.index = index
        self.position = position
        self.colorCodable = ColorCodable(color)
    }
    
    init(index: Int, position: Int, colorCodable: ColorCodable) {
        self.index = index
        self.position = position
        self.colorCodable = colorCodable
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.index = try container.decode(Int.self, forKey: .index)
        self.position = try container.decode(Int.self, forKey: .position)
        self.colorCodable = try container.decode(ColorCodable.self, forKey: .colorCodable)
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(index, forKey: .index)
        try container.encode(position, forKey: .position)
        try container.encode(colorCodable, forKey: .colorCodable)
    }
}
