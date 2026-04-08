//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct MovingLigthRayAnimation: View {
    var rayType: lightRay.rayTypes
    @State private var rayOffset = 0.0
    
    var body: some View {
        lightRay(rayType: rayType)
            .frame(width: 150, height: 50)
            .offset(x: rayOffset)
            .onAppear {
                rayOffset = rayType == .highEnergy ? -750 : 0
                withAnimation(.linear(duration: 3).delay(generateRandomDelay()).repeatForever(autoreverses: false)) {
                    rayOffset = rayType == .highEnergy ? 0 : 400
                    //generateRandomDelay()
                }
            }
    }
    
    func generateRandomDelay() -> Double {
        Double.random(in: 2...5)
    }
}

#Preview {
    MovingLigthRayAnimation(rayType: .highEnergy)
        .rotationEffect(Angle(degrees: 50))
}
