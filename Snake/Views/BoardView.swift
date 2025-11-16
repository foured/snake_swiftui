//
//  BoardView.swift
//  Snake
//
//  Created by Иван Топоров on 16.11.2025.
//

import SwiftUI

struct BoardView: View {
    private static let Spacing: CGFloat = 8

    @ObservedObject var state = GameState.shared

    var body: some View {
        GeometryReader { geo in
            let padding: CGFloat = Self.Spacing
            let fieldSize = CGFloat(state.fieldSize)

            let availW = max(0, geo.size.width - padding * 2)
            let availH = max(0, geo.size.height - padding * 2)

            let cellSideW = (availW - (fieldSize - 1) * Self.Spacing) / fieldSize
            let cellSideH = (availH - (fieldSize - 1) * Self.Spacing) / fieldSize
            let cellSide = max(1, min(cellSideW, cellSideH))

            let gridWidth = fieldSize * cellSide + (fieldSize - 1) * Self.Spacing
            let gridHeight = gridWidth

            let originX = (geo.size.width - gridWidth) / 2
            let originY = (geo.size.height - gridHeight) / 2

            ZStack {
                VStack(spacing: Self.Spacing) {
                    ForEach((0..<state.fieldSize).reversed(), id: \.self) { i in
                        HStack(spacing: Self.Spacing) {
                            ForEach(0..<state.fieldSize, id: \.self) { j in

                                let jOffset = i % 2 == 0 ? j : state.fieldSize - j - 1
                                let pos = i * state.fieldSize + 1 + jOffset

                                Rectangle()
                                    .fill(Color.cyan)
                                    .border(Color.black, width: 2)
                                    .frame(width: cellSide, height: cellSide)
                                    .overlay(
                                        Text("\(pos)")
                                            .font(.title3)
                                            .bold()
                                            .offset(x: -3, y: -1),
                                        alignment: .bottomTrailing
                                    )
                            }
                        }
                    }
                }
                .position(x: originX + gridWidth/2, y: originY + gridHeight/2)

                ForEach(state.snakes) { snake in
                    let start = coordinates(for: snake.tail, originX: originX, originY: originY, cellSide: cellSide)
                    let end = coordinates(for: snake.head, originX: originX, originY: originY, cellSide: cellSide)

                    SnakeView(start: CGPoint(x: start.x - originX, y: start.y - originY),
                              end: CGPoint(x: end.x - originX, y: end.y - originY),
                              cellSize: cellSide,
                              boardSize: state.fieldSize)
                        .frame(width: gridWidth, height: gridHeight)
                        .position(x: originX + gridWidth/2, y: originY + gridHeight/2)
                }

                ForEach(state.ladders) { ladder in
                    let b = coordinates(for: ladder.bottom, originX: originX, originY: originY, cellSide: cellSide)
                    let t = coordinates(for: ladder.top, originX: originX, originY: originY, cellSide: cellSide)

                    LadderView(bottom: CGPoint(x: b.x - originX, y: b.y - originY),
                               top: CGPoint(x: t.x - originX, y: t.y - originY),
                               cellSize: cellSide,
                               boardSize: state.fieldSize)
                        .frame(width: gridWidth, height: gridHeight)
                        .position(x: originX + gridWidth/2, y: originY + gridHeight/2)
                }

                ForEach(state.players) { player in
                    let p = coordinates(for: player.position, originX: originX, originY: originY, cellSide: cellSide)
                    let playersHere = state.getPlayers(at: player.position)
                    let index = playersHere.firstIndex(where: { $0.id == player.id }) ?? 0
                    let offset = tokenOffset(index: index, size: cellSide)

                    TokenView(id: player.index, color: player.color)
                        .frame(width: TokenView.getSide(for: cellSide),
                               height: TokenView.getSide(for: cellSide))
                        .position(x: p.x + offset.width,
                                  y: p.y + offset.height)
                        .animation(.easeInOut(duration: 0.35), value: player.position)
                }
            }
        }
    }

    func coordinates(for pos: Int, originX: CGFloat, originY: CGFloat, cellSide: CGFloat) -> CGPoint {
        let fieldSize = state.fieldSize
        let index = pos - 1
        var row = index / fieldSize
        var col = index % fieldSize

        if row % 2 == 1 {
            col = fieldSize - 1 - col
        }
        row = fieldSize - 1 - row

        let x = originX + CGFloat(col) * (cellSide + Self.Spacing) + cellSide / 2
        let y = originY + CGFloat(row) * (cellSide + Self.Spacing) + cellSide / 2
        return CGPoint(x: x, y: y)
    }
    
    func tokenOffset(index: Int, size: CGFloat) -> CGSize {
        let spacingX = size * 0.25
        let spacingY = size * 0.25

        let startX = -spacingX
        let startY = -spacingY * 0.7

        let row = index / 3
        let col = index % 3

        let x = startX + CGFloat(col) * spacingX
        let y = startY + CGFloat(row) * spacingY

        return CGSize(width: x, height: y)
    }
}

extension TokenView {
    static func getSide(for cellSide: CGFloat) -> CGFloat {
        max(12, min(36, cellSide * 0.6))
    }
}
