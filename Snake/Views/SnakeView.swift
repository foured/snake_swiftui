//
//  SnakeShape.swift
//  Snake
//
//  Created by Иван Топоров on 15.11.2025.
//
import SwiftUI

struct SnakeShape: Shape {
    let start: CGPoint
    let end: CGPoint
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let midY = (start.y + end.y) / 2
        path.move(to: start)
        
        path.addCurve(to: end,
                      control1: CGPoint(x: start.x - 30, y: midY - 40),
                      control2: CGPoint(x: end.x + 30, y: midY + 40))
        
        return path
    }
}

struct SnakeView: View {
    let start: CGPoint
    let end: CGPoint
    let cellSize: CGFloat
    let boardSize: Int

    
    var body: some View {
        GeometryReader { geo in
            SnakeShape(start: start, end: end)
                .stroke(Color.green.opacity(0.7), style: StrokeStyle(lineWidth: 6, lineCap: .round))
                .shadow(radius: 2)
                .overlay(
                    Circle()
                        .fill(Color.red.opacity(0.6))
                        .frame(width: 10, height: 10)
                        .position(start)
                )
        }
    }
}
