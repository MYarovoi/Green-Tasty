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
            initialValue: AppCoordinator(root: .mainTabs)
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
        .fullScreenCover(
            isPresented: Binding(
                get: { coordinator.authRoute != nil },
                set: { isPresented in
                    if !isPresented {
                        coordinator.dismissAuth()
                    }
                }
            )
        ) {
            if let authRoute = coordinator.authRoute {
                NavigationStack(path: $coordinator.authPath) {
                    factory.makeView(for: authRoute)
                        .navigationDestination(for: AppRoute.self) { route in
                            factory.makeView(for: route)
                        }
                }
            }
        }
        .environment(coordinator)
        .environment(sessionManager)
    }
}
