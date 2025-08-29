//
//  ContentView.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
            List {
                ForEach(AnimalType.allCases,id: \.self){ type in
                    NavigationLink(value: Route.animalType(type)) {
                        Text(type.rawValue.capitalized)
                            .font(.system(size: 20))
                    }
                }
            }
            .navigationTitle("Animals")
    }
}

#Preview {
    NavigationStack{
        ContentView()
            .navigationDestination(for: Route.self) { $0 }
    }
    .environmentObject(NavigationManager())
    
}
