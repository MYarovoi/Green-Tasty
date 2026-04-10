//
//  AppCoordinatorView.swift
//  Green-Tasty
//
//  Created by Sofiia Shalamai on 13.03.2026.
//

import SwiftUI

struct AppCoordinatorView: View {
    @State private var sessionManager: SessionManager = SessionManager(tokenManager: AccessTokenManager(), userManager: UserManager())
    @State var coordinator: AppCoordinator = AppCoordinator()
    @State var authCoordinator: AuthCoordinator = AuthCoordinator()
    @State private var isReady: Bool = false
    
    private var factory: AppFactory {
        AppFactory(
            coordinator: coordinator,
            authCoordinator: authCoordinator,
            sessionManager: sessionManager
        )
    }
    
//TODO: REFACTOR COORDINATOR
    var body: some View {
        Group {
            if !isReady {
                LaunchScreen()
            } else {
                if sessionManager.isUserAuthorized {
                    mainFlow
                } else {
                    authFlow
                }
            }
        }
        .task {
            sessionManager.appLaunch()
            try? await Task.sleep(for: .seconds(1))
            isReady = true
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
