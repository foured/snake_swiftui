//
//  SnakeModel.swift
//  Snake
//
//  Created by Иван Топоров on 16.11.2025.
//

import Foundation

struct SnakeModel: Identifiable, Codable, Equatable {
    let id: UUID
    let head: Int
    let tail: Int
    
    init(head: Int, tail: Int, id: UUID = UUID()) {
        self.head = head
        self.tail = tail
        self.id = id
    }
    
    static func == (lhs: SnakeModel, rhs: SnakeModel) -> Bool {
        lhs.id == rhs.id && lhs.head == rhs.head && lhs.tail == rhs.tail
    }
}
