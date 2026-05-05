//
//  ContentView.swift
//  Lab_04_OS_Security
//
//  Created by Daniil on 23.04.2026.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        VStack(spacing: 16) {
            Text("Victim App")
                .font(.title)

            Text("Статус: \(state.status)")
            Text("Получатель: \(state.user)")
            Text("Сумма: \(state.amount)")
        }
        .padding()
    }
}
