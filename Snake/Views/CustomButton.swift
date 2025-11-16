//
//  CustomButton.swift
//  Snake
//
//  Created by Иван Топоров on 16.11.2025.
//

import SwiftUI

struct CustomButton: View {
    var title: String
    var action: () -> Void
    
    init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    var body: some View {
        Button(LocalizedStringKey(title)) {
            action()
        }
        .padding()
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(8)
        .padding()
    }
}
