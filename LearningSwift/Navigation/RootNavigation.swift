import SwiftUI



struct RootView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Open Details", value: Route.details(id: 42))
                NavigationLink("Open Settings", value: Route.settings)
            }
            .navigationTitle("Home")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .details(let id):
                    DetailsView(id: id)
                case .settings:
                    SettingsView()
                }
            }
        }
    }
}
enum Route: Hashable {
    case details(id: Int)
    case settings
}
struct DetailsView: View {
    let id: Int
    var body: some View {
        Text("Details: \(id)")
            .navigationTitle("Details")
    }
}
struct SettingsView: View {
    var body: some View {
        Text("Settings")
            .navigationTitle("Settings")
    }
}

#Preview {
    RootView()
}
