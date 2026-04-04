//
//  Grid.swift
//  LearningSwift
//
//  Created by Faron Gottlieb on 2026/04/04.
//

import SwiftUI

struct Grid: View {
    var body: some View {
//        GridVertical(gridSize: .fixed(94))
//        GridVertical(gridSize: .flexible(minimum: 50, maximum: 100))
//        GridVertical(gridSize: .adaptive(minimum: 50, maximum: 100))
//        GridHorizontal(gridSize: .fixed(94))
        MixedVertical()
    }
}

#Preview {
    Grid()
}

struct GridVertical: View {
    var gridSize: GridItem.Size
    let items = Array(1...10)
    
    private var columns: [GridItem] {
        Array(
            repeating: GridItem(gridSize, spacing: 2),
            count: 2
        )
    }
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(items, id: \.self) { i in
                    BlockCell(index: i)
                }
            }
        }
    }
}

struct GridHorizontal: View {
    let items = Array(1...10)
    var gridSize: GridItem.Size

    private var rows: [GridItem] {
        Array(
            repeating: GridItem(gridSize, spacing: 2),
            count: 2
        )
    }
    
    var body: some View {
        ScrollView(.horizontal) {
            LazyHGrid(rows: rows, spacing: 4) {
                ForEach(items, id: \.self) { i in
                    BlockCell(index: i)
                        .frame(width: 80)
                }
            }
            .padding(.horizontal)
        }
    }
}

struct MixedVertical: View {
    let items = Array(1...10)
    
    private var columns: [GridItem] = [GridItem(.fixed(80)), GridItem(.flexible()), GridItem(.fixed(80))]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(items, id: \.self) { i in
                    BlockCell(index: i)
                }
            }
        }
    }
}

struct BlockCell: View {
    let index: Int
    
    private var color: Color {
        let colors: [Color] = [.purple, .teal, .orange, .pink, .blue, .green]
        
        return colors[index % colors.count].opacity(0.3)
    }
    
    var body: some View {
        Rectangle()
            .fill(color)
            .aspectRatio(1, contentMode: .fit)
            .overlay {
                Text("\(index)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
    }
}

