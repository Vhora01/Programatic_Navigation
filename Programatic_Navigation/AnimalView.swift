//
//  AnimalView.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import SwiftUI

struct AnimalView : View {
    @EnvironmentObject private var navManager:NavigationManager
    let animal:[Animal]
    var body: some View {
        List {
            ForEach(animal) { animal in
                NavigationLink(value: Route.animalDetail(animal)) {
                    Text(animal.name.capitalized)
                        .font(.system(size: 20))
                }
            }
        }
        .navigationTitle(animal.first?.type.rawValue.capitalized ?? "")
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                HStack {
                    Button {
                        navManager.goBack()
                    } label: {
                        Image(systemName: "arrow.left.circle")
                            .resizable()
                            .scaledToFit()
                            .frame(width:35)
                            .foregroundStyle(.black.opacity(0.5))
                    }
                    Spacer()
                }.padding([.leading],5)
            }
        }
    }
}

#Preview {
    NavigationStack{
        AnimalView(animal: animals.filter({$0.type == .mammals}))
            .navigationDestination(for: Route.self) { $0 }
    }
    .environmentObject(NavigationManager())
}
