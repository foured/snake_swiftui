//
//  TokenView.swift
//  Snake
//
//  Created by Иван Топоров on 13.11.2025.
//

import SwiftUI

struct TokenView: View {
    let id: Int
    let color: Color
    
    var body: some View {
        ZStack {
            Circle()
                .fill(color)
                .frame(width: Self.getSide(), height: Self.getSide())
            
            Text("\(id)")
                .font(.title3)
                .bold()
        }
    }
    
    static func getSide() -> CGFloat {
        let state = GameState.shared
        return state.fieldSize < 5 ? 30 : 20
    }
}

#Preview {
    TokenView(id: 1, color: Color.green)
}
