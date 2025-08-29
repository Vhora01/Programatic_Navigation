//
//  NavigationManager.swift
//  Programatic_Navigation
//
//  Created by Prakash on 29/08/25.
//

import SwiftUI

class NavigationManager : ObservableObject{
    @Published var route = [Route]()
    
    func push(to screen:Route){
        route.append(screen)
    }
    func popToRoot(){
        route = []
    }
    func goBack(){
        route.popLast()
    }
}
