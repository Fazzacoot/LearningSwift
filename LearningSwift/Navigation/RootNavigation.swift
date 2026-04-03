import SwiftUI

struct RootView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Open Details", value: RouteNavigation.details(id: 42))
                NavigationLink("Open Settings", value: RouteNavigation.settings)
            }
            .navigationTitle("Home")
            .navigationDestination(for: RouteNavigation.self) { route in
                switch route {
                case .details(let id):
                    DetailsViewRoot(id: id)
                case .settings:
                    SettingsViewRoot()
                }
            }
        }
    }
}
enum RouteNavigation: Hashable {
    case details(id: Int)
    case settings
}
struct DetailsViewRoot: View {
    let id: Int
    var body: some View {
        Text("Details: \(id)")
            .navigationTitle("Details")
    }
}
struct SettingsViewRoot: View {
    var body: some View {
        Text("Settings")
            .navigationTitle("Settings")
    }
}

#Preview {
    RootView()
}
