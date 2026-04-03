//
//  StateNavigation.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/03/31.
//

import SwiftUI

enum RouteEnum: Hashable {
    case home
    case detail(id: Int)
    case settings
}

import Observation

@Observable
class Router {
    var path: [RouteEnum] = []
    
    func gotTo(_ route: RouteEnum) {
        path.append(route)
    }
    
    func goBack() {
        _ = path.popLast()
    }
    
    func reset() {
        path.removeAll()
    }
}

struct StateNavigation: View {
    @State private var router = Router()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            HomeViewState(router: router)
                .navigationDestination(for: RouteEnum.self) { route in
                    switch route {
                    case .home:
                        HomeViewState(router: router)
                    case .detail(let id):
                        DetailViewState(id: id, router: router)
                    case .settings:
                        SettingsViewState(router: router)
                    }
                }
        }
    }
}


struct HomeViewState: View {
    var router: Router
    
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

struct DetailViewState: View {
    let id: Int
    var router: Router
    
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

struct SettingsViewState: View {
    var router: Router
    var body: some View {
        Text("Settings")
            .navigationTitle("Settings")
    }
}
#Preview {
    StateNavigation()
}
