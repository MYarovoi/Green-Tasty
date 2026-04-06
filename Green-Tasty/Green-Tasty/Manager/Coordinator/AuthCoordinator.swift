//
//  AuthCoordinator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 31.03.2026.
//

import SwiftUI
import Observation

@Observable
final class AuthCoordinator {
    var path = NavigationPath()
    var root: AppRoute?
    
    func present(_ route: AppRoute) {
        path = NavigationPath()
        root = route
    }
    
    func setRoot(_ route: AppRoute) {
        path = NavigationPath()
        root = route
    }
    
    func push(_ route: AppRoute) {
        path.append(route)
    }
    
    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func dismiss() {
        path = NavigationPath()
        root = nil
    }
}
