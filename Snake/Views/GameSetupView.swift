//
//  GameSetupView.swift
//  Snake
//
//  Created by Иван Топоров on 16.11.2025.
//

import SwiftUI

struct GameSetupView: View {
    @Binding var showSheet: Bool
    @State private var numPlayers = 4
    @State private var fieldSize = 5
    var onStart: (_ players: Int, _ size: Int) -> Void

    var body: some View {
        VStack(spacing: 20) {
            Text("game_settings")
                .font(.title)
                .bold()

            HStack {
                Text(String(format: NSLocalizedString("turn_text", comment: ""), numPlayers))
                Stepper("", value: $numPlayers, in: 2...6)
                    .labelsHidden()
            }

            HStack {
                Text(String(format: NSLocalizedString("field_size", comment: ""), fieldSize, fieldSize))
                Stepper("", value: $fieldSize, in: 4...6)
                    .labelsHidden()
            }

            HStack(spacing: 20) {
                Button("cancel") {
                    showSheet = false
                }
                .padding()
                .background(Color.gray.opacity(0.6))
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("start") {
                    onStart(numPlayers, fieldSize)
                    showSheet = false
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)
            }
        }
        .padding()
        .frame(maxWidth: 300)
    }
}
