//
//  AppCoordinator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI
import Observation

@MainActor
@Observable
final class AppCoordinator {
    var path = NavigationPath()
    var root: AppRoute = .login()
    var sheet: AppRoute?
    
    init(root: AppRoute = .login()) {
        self.root = root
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
    
    func popToRoot() {
        path = NavigationPath()
    }
    
    func presentSheet(_ route: AppRoute) {
        sheet = route
    }
    
    func dismissSheet() {
        sheet = nil
    }
}
