//
//  AppCoordinator.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI
import Combine

final class AppCoordinator: ObservableObject {
    enum Root {
        case login
        case mainTabs
    }
    
    @Published var path = NavigationPath()
    @Published var root: Root = .login
    @Published var selectedTab: MainTab = .home
    
    func showLogin() {
        path = NavigationPath()
        root = .login
    }
    
    func showMainTabs() {
        path = NavigationPath()
        root = .mainTabs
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
    
    func switchTab(to tab: MainTab) {
        selectedTab = tab
    }
    
    func logout() {
        selectedTab = .home
        showLogin()
    }
    
}
