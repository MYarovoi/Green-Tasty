//
//  AppCoordinatorView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct AppCoordinatorView: View {
    @State private var sessionManager: SessionManager
    @State private var coordinator: AppCoordinator
    @State private var authCoordinator: AuthCoordinator
    
    init() {
        let sessionManager = SessionManager(tokenStorage: TokenStorage())
        
        _sessionManager = State(initialValue: sessionManager)
        _coordinator = State(
            initialValue: AppCoordinator(root: .mainTabs)
        )
        _authCoordinator = State(initialValue: AuthCoordinator())
    }
    
    private var factory: AppFactory {
        AppFactory(
            coordinator: coordinator,
            authCoordinator: authCoordinator,
            sessionManager: sessionManager
        )
    }
    
    var body: some View {
        Group {
            if sessionManager.isAuthorized {
                mainFlow
            } else {
                authFlow
            }
        }
    }
    
    private var mainFlow: some View {
        NavigationStack(path: $coordinator.path) {
            factory.makeView(for: coordinator.root)
                .navigationDestination(for: AppRoute.self) { route in
                    factory.makeView(for: route)
                }
        }
        .sheet(
            isPresented: Binding(
                get: { coordinator.sheet != nil },
                set: { isPresented in
                    if !isPresented {
                        coordinator.dismissSheet()
                    }
                }
            )
        ) {
            if let sheetRoute = coordinator.sheet {
                factory.makeView(for: sheetRoute)
            }
        }
    }
    
    private var authFlow: some View {
        NavigationStack(path: $authCoordinator.path) {
            factory.makeView(for: authCoordinator.root ?? .login())
                .navigationDestination(for: AppRoute.self) { route in
                    factory.makeView(for: route)
                }
        }
    }
}
