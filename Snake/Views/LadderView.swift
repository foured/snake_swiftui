//
//  LadderView.swift
//  Snake
//
//  Created by Иван Топоров on 15.11.2025.
//

import SwiftUI

struct LadderView: View {
    let bottom: CGPoint
    let top: CGPoint
    let cellSize: CGFloat
    let boardSize: Int
    
    var body: some View {
        GeometryReader { geo in
            Path { path in
                path.move(to: CGPoint(x: bottom.x - 10, y: bottom.y))
                path.addLine(to: CGPoint(x: top.x - 10, y: top.y))
                
                path.move(to: CGPoint(x: bottom.x + 10, y: bottom.y))
                path.addLine(to: CGPoint(x: top.x + 10, y: top.y))
            }
            .stroke(Color.brown.opacity(0.9), lineWidth: 4)
            .shadow(radius: 2)
            
            ForEach(0..<5) { i in
                let t = CGFloat(i) / 4
                let crossX1 = bottom.x - 10 + (top.x - bottom.x) * t
                let crossY1 = bottom.y + (top.y - bottom.y) * t
                let crossX2 = bottom.x + 10 + (top.x - bottom.x) * t
                let crossY2 = bottom.y + (top.y - bottom.y) * t
                Path { path in
                    path.move(to: CGPoint(x: crossX1, y: crossY1))
                    path.addLine(to: CGPoint(x: crossX2, y: crossY2))
                }
                .stroke(Color.brown.opacity(0.9), lineWidth: 3)
                .shadow(radius: 2)
            }
        }
    }
}
