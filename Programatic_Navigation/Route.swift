//
//  Route.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//
import SwiftUI

enum Route:Hashable{
    case animalType(AnimalType)
    case animalDetail(Animal)
}


extension Route : View{
    var body: some View{
        switch self {
        case .animalType(let animalType):
            AnimalView(animal: animals.filter({$0.type == animalType}))
        case .animalDetail(let animal):
            AnimalDetailView(animal: animal)
        }
    }
}
