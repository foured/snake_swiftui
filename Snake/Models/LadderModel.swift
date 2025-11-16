//
//  LadderModel.swift
//  Snake
//
//  Created by Иван Топоров on 16.11.2025.
//

import Foundation

struct LadderModel: Identifiable, Codable, Equatable {
    let id: UUID
    let top: Int
    let bottom: Int
    
    init(top: Int, bottom: Int, id: UUID = UUID()) {
        self.top = top
        self.bottom = bottom
        self.id = id
    }
    
    static func == (lhs: LadderModel, rhs: LadderModel) -> Bool {
        lhs.id == rhs.id && lhs.top == rhs.top && lhs.bottom == rhs.bottom
    }
}
