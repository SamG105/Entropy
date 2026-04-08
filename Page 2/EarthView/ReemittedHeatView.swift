//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct ReemittedHeatView: View {
    
    var body: some View {
        ZStack {
            ForEach(0..<5) { _ in
                MovingLigthRayAnimation(rayType: .highEnergy)
                    .offset(y: Double.random(in: -10...10) * 7.5)
            }
            ForEach(0..<15) { _ in
                MovingLigthRayAnimation(rayType: .lowEnergy)
                    .rotationEffect(Angle(degrees: Double.random(in: -130...130)), anchor: .center)
                    //.offset(y: Double.random(in: -10...10) * 7.5)
            }
            ZStack {
                Circle()
                    .frame(height: 230)
                    .foregroundStyle(.background)
                Image(systemName: "globe.americas.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 240)
                    .foregroundStyle(.green)
            }
        }
    }
}

#Preview {
    ReemittedHeatView()
}
