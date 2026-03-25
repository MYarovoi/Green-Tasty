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
    
    init() {
        let sessionManager = SessionManager(tokenStorage: TokenStorage())
        
        _sessionManager = State(initialValue: sessionManager)
        _coordinator = State(
            initialValue: AppCoordinator(
                root: sessionManager.isAuthorized ? .mainTabs : .login()
            )
        )
    }
    
    private var factory: AppFactory {
        AppFactory(
            coordinator: coordinator,
            sessionManager: sessionManager
        )
    }
    
    var body: some View {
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
        .onChange(of: sessionManager.isAuthorized) { _, isAuthorized in
            coordinator.setRoot(isAuthorized ? .mainTabs : .login())
        }
        .environment(coordinator)
        .environment(sessionManager)
    }
}
