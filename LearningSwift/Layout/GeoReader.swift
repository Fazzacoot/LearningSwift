//
//  GeoReader.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/04/04.
//

import SwiftUI

struct GeoReader: View {
    var body: some View {
        //        ProgressBar(progress: 30)
//        BasicGeReader()
//        ResponsiveCircleView()
        ResponsiveRectangleView()
    }
}

#Preview {
    GeoReader()
}
struct BasicGeReader: View {
    var body: some View {
        GeometryReader { geometry in
            VStack {
                Text("Width: \(geometry.size.width)")
                Text("Height: \(geometry.size.height)")
            }
        }
    }
}

struct ProgressBar: View {
    var progress: CGFloat  // 0.0 to 1.0
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Color.secondary.opacity(0.2))
                Capsule()
                    .fill(Color.purple)
                    .frame(width: geo.size.width * progress)
            }
        }
        .frame(height: 8)
    }
}

struct ResponsiveCircleView: View {
    var body: some View {
        GeometryReader { geometry in
            Circle()
                .fill(Color.blue)
                .frame(width: geometry.size.width * 0.5, height: geometry.size.width * 0.5)
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
        }
        .background(Color.gray.opacity(0.2)) // Background to see the bounds
    }
}

struct ResponsiveRectangleView: View {
    var body: some View {
        GeometryReader { geometry in
            Rectangle()
                .fill(Color.green)
                .frame(width: geometry.size.width * 0.7, height: 100)
                .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
        }
        .background(Color.orange.opacity(0.2))
    }
}

