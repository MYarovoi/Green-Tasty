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
    var root: AppRoute = .mainTabs
    var sheet: AppRoute?
    
    var authPath = NavigationPath()
    var authRoute: AppRoute?
    var pendingProtectedRoute: AppRoute?
    
    init(root: AppRoute = .mainTabs) {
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
    
    func presentAuth(
        _ route: AppRoute,
        redirectTo protectedRoute: AppRoute? = nil
    ) {
        authPath = NavigationPath()
        authRoute = route
        pendingProtectedRoute = protectedRoute
    }
    
    func setAuthRoot(_ route: AppRoute) {
        authPath = NavigationPath()
        authRoute = route
    }
    
    func pushAuth(_ route: AppRoute) {
        authPath.append(route)
    }
    
    func popAuth() {
        guard !authPath.isEmpty else { return }
        authPath.removeLast()
    }
    
    func dismissAuth() {
        authPath = NavigationPath()
        authRoute = nil
        pendingProtectedRoute = nil
    }
    
    func completeAuthorizationFlow() {
        let pendingRoute = pendingProtectedRoute
        
        pendingProtectedRoute = nil
        dismissAuth()
        
        if let pendingRoute {
            presentSheet(pendingRoute)
        }
    }
}
