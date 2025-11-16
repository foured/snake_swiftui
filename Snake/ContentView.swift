//
//  ContentView.swift
//  Snake
//
//  Created by Иван Топоров on 13.11.2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var state = GameState.shared
    @State private var showSetup = false
    @State private var info_text = ""
    
    var body: some View {
        VStack {
            BoardView()
            Text(String(format: NSLocalizedString("turn_text", comment: ""), state.turn))
                .font(.title2)
                .bold()
            
            if !state.gameEnded {
                CustomButton("roll_dice") {
                    let res = state.doMove()
                    info_text = String(format: NSLocalizedString("roll_res", comment: ""), res.roll)
                    if res.ladder {
                        info_text += NSLocalizedString("ladder_res", comment: "")
                    }
                    if res.snake {
                        info_text += NSLocalizedString("snake_res", comment: "")
                    }
                    if state.gameEnded {
                        info_text += String(format: NSLocalizedString("game_end", comment: ""), state.turn)
                    }
                }
            }
            
            Text(info_text)
                .font(.title2)
                .bold()
            
            CustomButton("restart") {
                showSetup = true
            }
            Text("              Фича^^^^^^^\n(специально не переведено)")
        }
        .sheet(isPresented: $showSetup) {
            GameSetupView(showSheet: $showSetup) { players, size in
                state.numPlayers = players
                state.fieldSize = size
                state.startGame()
            }
        }
    }
}

#Preview {
    ContentView()
}
