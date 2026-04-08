//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-18.
//

import SwiftUI

struct AtomBlockView: View {
    @State var gridSize: CGSize
    var atomEnergy: [Binding<Int>]
    
    var body: some View {
        GeometryReader { geometry in
            let cellSize = determineCellSize(in: geometry, withGridSize: gridSize)
            ZStack {
                ForEach(0..<Int(gridSize.height), id: \.self) { row in
                    ForEach(0..<Int(gridSize.width), id: \.self) { col in
                        AtomStructureView(col: col, row: row, gridSize: gridSize, cellSize: cellSize, atomEnergy: atomEnergy, lineBuffer: cellSize / 3.5)
                            
                    }
                }
            }
        }
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(makecolorFor(energy: atomEnergy.map{$0.wrappedValue}.reduce(0, +), withGridSize: gridSize).opacity(1))
        }
    }
    
    func determineCellSize(in geometry: GeometryProxy, withGridSize gridSize: CGSize) -> CGFloat {
        var columnWidth: CGFloat {
            geometry.size.width / gridSize.width
        }
        var columnHeight: CGFloat {
            geometry.size.height / gridSize.height
        }
        
        return min(columnWidth, columnHeight)
    }
    func makecolorFor(energy: Int, withGridSize gridSize: CGSize) -> Color {
        let relativeAmountOfHeat: Double = Double(energy) / Double(gridSize.height * gridSize.width * 2) //- 0.25
        let clampedValue = min(max(relativeAmountOfHeat, 0.0), 1.0)
        print(relativeAmountOfHeat, clampedValue)
        let hue = ((1.0 - clampedValue))
        print("hue: \(hue)")
        return Color(hue: (10/360), saturation: relativeAmountOfHeat, brightness: 0.9).opacity(0.4)
    }
}

struct AtomStructureView: View {
    var col: Int
    var row: Int
    var gridSize: CGSize
    let cellSize: CGFloat
    var atomEnergy: [Binding<Int>]
    
    let lineBuffer: CGFloat
    
    var body: some View {
        let index = row * Int(gridSize.width) + col
        let position = CGPoint(x: CGFloat(col) * cellSize + cellSize / 2,
                               y: CGFloat(row) * cellSize + cellSize / 2)
        
        AtomView(amountOfHeat: atomEnergy[index])
            .position(position)
        
        if CGFloat(col) < gridSize.width - 1 {
            Path { path in
                let startPosition = CGPoint(x: position.x + lineBuffer, y: position.y)
                let endPosition = CGPoint(x: position.x + cellSize - lineBuffer, y: position.y)
                path.move(to: startPosition)
                path.addLine(to: endPosition)
                
            }.stroke(Color.gray, lineWidth: 4)
        }
        
        if CGFloat(row) < gridSize.height - 1 {
            Path { path in
                let startPosition = CGPoint(x: position.x, y: position.y + lineBuffer)
                let endPosition = CGPoint(x: position.x, y: position.y  + cellSize - lineBuffer)
                path.move(to: startPosition)
                path.addLine(to: endPosition)
                
            }.stroke(Color.gray, lineWidth: 4)
        }
    }
}
