//
//  BasicNavigation.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/03/31.
//

import SwiftUI

struct BasicNavigation: View {
    var body: some View {
        NavigationStack {
            VStack {
                NavigationLink("Go to Detail", value: "detail")
            }
            .navigationDestination(for: String.self) { value in
                switch value {
                case "detail":
                    DetailView()
                default:
                    Text("Unknown")
                }
            }
        }
    }
}

struct DetailView: View {
    var body: some View {
        Text("Detail Screen")
    }
}

#Preview {
    BasicNavigation()
}
