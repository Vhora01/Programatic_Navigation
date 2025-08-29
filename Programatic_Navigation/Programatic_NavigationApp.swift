//
//  Programatic_NavigationApp.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import SwiftUI

@main
struct Programatic_NavigationApp: App {
    @StateObject private var navManager = NavigationManager()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path:$navManager.route){
                ContentView()
                    .navigationDestination(for: Route.self) { $0 }
            }
            .environmentObject(navManager)
        }
    }
}
