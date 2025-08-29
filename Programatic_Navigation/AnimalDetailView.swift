//
//  AnimalDetailView.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import SwiftUI

struct AnimalDetailView : View {
    @EnvironmentObject private var navManager:NavigationManager
    let animal : Animal
    var body: some View {
        VStack{
            List {
                Section{
                    Image(animal.name)
                        .resizable()
                        .scaledToFill()
                        .scaleEffect(1, anchor: .bottomTrailing)
                }
                Section {
                    LabeledContent("Name", value: animal.name.capitalized)
                    LabeledContent("Type", value: animal.type.rawValue.capitalized)
                }
                Section {
                    Text(animal.desciption)
                }
                
                Section {
                    HStack{
                        Spacer()
                        Button("Back"){
                            navManager.popToRoot()
                        }
                        Spacer()
                    }
                }
            }
            .navigationTitle("Animal Detail")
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
}

#Preview {
    NavigationStack{
        AnimalDetailView(animal: animals[0])
    }
    .environmentObject(NavigationManager())
}
