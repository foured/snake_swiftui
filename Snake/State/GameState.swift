//
//  GameState.swift
//  Snake
//
//  Created by Иван Топоров on 13.11.2025.
//

import SwiftUI

public class GameState: ObservableObject {
    private static let saveKey = "SnakeGameSave"
    static let shared = GameState()
    static let mainColors: [Color] = [
        .red,
        .blue,
        .green,
        .yellow,
        .orange,
        .purple
    ]
    
    @Published var fieldSize: Int = 4
    @Published var numPlayers: Int = 4
    @Published var players = [PlayerModel]()
    @Published var snakes = [SnakeModel]()
    @Published var ladders = [LadderModel]()
    @Published var turn: Int = 1
    @Published var gameEnded = false
    
    var screenRect: CGRect = CGRect()
    
    init() {
        let loaded = loadGame()
        if !loaded {
            startGame()
        }
    }
    
    func startGame() {
        screenRect = UIScreen.main.bounds
        turn = 1
        gameEnded = false
        players.removeAll()
        snakes.removeAll()
        ladders.removeAll()
        
        for i in 0..<numPlayers {
            players.append(PlayerModel(index: i + 1, position: 1, color: Self.mainColors[i]))
        }
        
        let boardField = fieldSize * fieldSize
        
        var numSnakes: Int
        var numLadders: Int
        if fieldSize == 6 {
            numSnakes = 4
            numLadders = 4
        }
        else if fieldSize == 5 {
            numSnakes = 3
            numLadders = 3
        }
        else {
            numSnakes = 2
            numLadders = 1
        }
        
        for _ in 1...numSnakes {
            var snakeHead = Int.random(in: fieldSize...boardField - 2)
            while snakes.contains(where: { abs($0.head - snakeHead) <= 2 }) {
                snakeHead = Int.random(in: fieldSize...boardField - 2)
            }
            
            var minPos = snakeHead - 6
            for snake in snakes {
                if snake.head < snakeHead && snake.head > minPos {
                    minPos = snake.head + 1
                }
            }
            
            var snakeTail = Int.random(in: max(1, minPos)...snakeHead - 2)
            while snakes.contains(where: { $0.head == snakeTail || $0.tail == snakeTail }) {
                snakeTail = Int.random(in: max(1, minPos)...snakeHead - 2)
            }
            
            snakes.append(SnakeModel(head: snakeHead, tail: snakeTail))
        }
        
        for _ in 0..<numLadders {
            var top = Int.random(in: fieldSize*2...boardField-2)
            while ladders.contains(where: { abs($0.top - top) <= 1 || $0.bottom == top }) ||
                    snakes.contains(where: { $0.head == top || $0.tail == top }) {
                top = Int.random(in: fieldSize*2...boardField-2)
            }
            
            let (rStart, rEnd) = getRow(pos: top)
            var bottom = Int.random(in: max(1, rStart - fieldSize)...rEnd - fieldSize)
            while ladders.contains(where: { $0.top == bottom || $0.bottom == bottom }) ||
                    snakes.contains(where: { $0.head == bottom || $0.tail == bottom }) {
                bottom = Int.random(in: max(1, rStart - fieldSize)...rEnd - fieldSize)
            }
            
            ladders.append(LadderModel(top: top, bottom: bottom))
        }
        saveGame()
    }
    
    func getPlayers(at position: Int) -> [PlayerModel] {
        return players.filter { $0.position == position }
    }
    
    func getRow(pos: Int) -> (Int, Int){
        if pos == 0{
            return (0, fieldSize - 1)
        }
        let idx = pos / fieldSize
        return (idx * fieldSize, (idx + 1) * fieldSize - 1)
    }
    
    func doMove() -> MoveResult {
        var res = MoveResult(roll: rollDice(), snake: false, ladder: false)
        
        players[turn - 1].position += res.roll
        players[turn - 1].position = min(players[turn - 1].position, fieldSize * fieldSize)
        var pos = players[turn - 1].position
        for ladder in ladders {
            if ladder.bottom == pos {
                res.ladder = true
                pos = ladder.top
                players[turn - 1].position = pos
                break
            }
        }
        if pos >= fieldSize * fieldSize {
            gameEnded = true
            saveGame()
            return res
        }
        if !res.ladder{
            for snake in snakes {
                if snake.head == pos {
                    res.snake = true
                    pos = snake.tail
                    players[turn - 1].position = pos
                    break
                }
            }
        }
        nextTurn()
        saveGame()
        return res
    }
    
    func nextTurn() {
        turn += 1
        if turn > numPlayers {
            turn = 1
        }
    }
    
    func rollDice() -> Int {
        return Int.random(in: 1...6)
    }
    
    func saveGame() {
        let saveData = GameSaveData(
            fieldSize: fieldSize,
            numPlayers: numPlayers,
            players: players,
            snakes: snakes,
            ladders: ladders,
            turn: turn,
            gameEnded: gameEnded
        )
        
        if let data = try? JSONEncoder().encode(saveData) {
            UserDefaults.standard.set(data, forKey: Self.saveKey)
        }
    }
    
    @discardableResult
    func loadGame() -> Bool {
        guard let data = UserDefaults.standard.data(forKey: Self.saveKey),
              let save = try? JSONDecoder().decode(GameSaveData.self, from: data)
        else {
            return false
        }

        self.fieldSize = save.fieldSize
        self.numPlayers = save.numPlayers
        self.players = save.players
        self.snakes = save.snakes
        self.ladders = save.ladders
        self.turn = save.turn
        self.gameEnded = save.gameEnded

        return true
    }
    
    func clearSave() {
        UserDefaults.standard.removeObject(forKey: Self.saveKey)
    }
}

struct MoveResult {
    let roll: Int
    var snake: Bool
    var ladder: Bool
}

struct GameSaveData: Codable {
    let fieldSize: Int
    let numPlayers: Int
    let players: [PlayerModel]
    let snakes: [SnakeModel]
    let ladders: [LadderModel]
    let turn: Int
    let gameEnded: Bool
}
