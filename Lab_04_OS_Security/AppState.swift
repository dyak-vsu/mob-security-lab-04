//
//  AppState.swift
//  Lab_04_OS_Security
//
//  Created by Daniil on 23.04.2026.
//

import Foundation

final class AppState: ObservableObject {
    static let shared = AppState()

    @Published var status: String = "Ожидание команды"
    @Published var user: String = "-"
    @Published var amount: String = "-"

    private init() {}
}
