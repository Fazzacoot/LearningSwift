//
//  EnvironmentNavigation.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/03/31.
//

import SwiftUI

enum RouteEnumEnv: Hashable {
    case home
    case detail(id: Int)
    case settings
}

@Observable
class RouterEnv {
    var path: [RouteEnumEnv] = []

    func gotTo(_ route: RouteEnumEnv) {
        path.append(route)
    }
    
    func goBack() {
        _ = path.popLast()
    }
    
    func reset() {
        path.removeAll()
    }
}




struct EnvironmentNavigation: View {
    @State private var router = RouterEnv()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            HomeViewEnv()
                .navigationDestination(for: RouteEnumEnv.self) { route in
                    switch route {
                    case .home: HomeViewEnv()
                    case .detail(let id): DetailViewEnv(id: id)
                    case .settings: SettingsViewEnv()
                    }
                }
        }.environment(router)
        
        
    }
}

struct HomeViewEnv: View {
    @Environment(RouterEnv.self) private var router
    var body: some View {
        VStack {
            Button("Go to Detail") {
                router.gotTo(.detail(id: 42))
            }
            
            Button("Go to Settings") {
                router.gotTo(.settings)
            }
        }
    }
}

struct DetailViewEnv: View {
    @Environment(RouterEnv.self) private var router
    let id: Int
    
    var body: some View {
        VStack {
            Text("Detail \(id)")
            
            Button("Go deeper") {
                router.gotTo(.detail(id: id + 1))
            }
            
            Button("Go settings") {
                router.gotTo(.settings)
            }
            
            Button("Back") {
                router.goBack()
            }
            
            Button("Reset") {
                router.reset()
            }
        }
    }
}

struct SettingsViewEnv: View {
    var body: some View {
        Text("Settings")
            .navigationTitle("Settings")
    }
}

#Preview {
    EnvironmentNavigation()
}
