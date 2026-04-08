//
//  File.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct lightRay: View {
    var rayType: rayTypes
    
    let frame: CGRect = CGRect(x: 0, y: 0, width: 150, height: 50)
    
    // Gradients to colour the light rays
    let highEnergyRayGradient: LinearGradient = .init(colors: [
        .init(hue: 213.0 / 360.0, saturation: 0.46, brightness: 0.97, opacity: 0),
        .init(hue: 213.0 / 360.0, saturation: 0.46, brightness: 0.97, opacity: 0.75),
        .init(hue: 213.0 / 360.0, saturation: 0.46, brightness: 0.97, opacity: 1),
        .init(hue: 213.0 / 360.0, saturation: 0.46, brightness: 0.97, opacity: 0.75),
        .init(hue: 213.0 / 360.0, saturation: 0.46, brightness: 0.97, opacity: 0)
    ], startPoint: .leading, endPoint: .trailing)
    let lowEnergyRayGradient: LinearGradient = .init(colors: [
        .red.opacity(0),
        .red.opacity(0.75),
        .red,
        .red.opacity(0.75),
        .red.opacity(0)
    ], startPoint: .leading, endPoint: .trailing)
    
    var body: some View {
        let numberOfPeaks: Int = rayType == .highEnergy ? 20 : 5
        let amplitude: CGFloat = frame.height / 2
        
        let origin: CGPoint = CGPoint(x: frame.minX, y: frame.midY)
        let wavelenght: CGFloat = frame.width / CGFloat(numberOfPeaks)
        
        Path { path in
            path.move(to: origin)
            
            for i in 0..<numberOfPeaks {
                let endpoint: CGPoint = CGPoint(x: wavelenght * CGFloat(i + 1),
                                                y: origin.y
                )
                
                let control1: CGPoint = CGPoint(
                    x: (wavelenght * CGFloat(i)) + (wavelenght * 0.33),
                    y: origin.y - amplitude
                )
                
                let control2: CGPoint = CGPoint(
                    x: (wavelenght * CGFloat(i)) + (wavelenght * 0.66),
                    y: origin.y + amplitude
                )
                
                path.addCurve(to: endpoint, control1: control1, control2: control2)
            }
        }
        .stroke(rayType == .highEnergy ? highEnergyRayGradient : lowEnergyRayGradient , lineWidth: 2.5)
            
    }
    
    enum rayTypes {
        case highEnergy, lowEnergy
    }
}

#Preview {
    VStack {
        lightRay(rayType: .highEnergy)
            .frame(width: 150, height: 500)
            .padding()
            
        lightRay(rayType: .lowEnergy)
            .frame(width: 150, height: 500)
            .padding()
    }
}
