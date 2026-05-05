//
//  Lab_04_OS_SecurityApp.swift
//  Lab_04_OS_Security
//
//  Created by Daniil on 23.04.2026.
//

import SwiftUI

@main
struct VictimAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(AppState.shared)
                .onOpenURL { url in
                    guard url.scheme == "victimapp" else { return }

                    let comps = URLComponents(url: url, resolvingAgainstBaseURL: false)
                    let action = comps?.queryItems?.first(where: { $0.name == "action" })?.value
                    let amount = comps?.queryItems?.first(where: { $0.name == "amount" })?.value
                    let user = comps?.queryItems?.first(where: { $0.name == "user" })?.value

                    if action == "transfer" {
                        AppState.shared.user = user ?? "-"
                        AppState.shared.amount = amount ?? "-"
                        AppState.shared.status = "Перевод выполнен"
                    }
                }
        }
    }
}
