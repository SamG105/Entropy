//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-16.
//

import SwiftUI

struct AtomView: View {
    @State private var offsetX: CGFloat = 0
    @State private var offsetY: CGFloat = 0
    @Binding var amountOfHeat: Int
    @State var size: CGFloat = 20
    
    var body: some View {
        Circle()
            .fill(amountOfHeat == 0 ? .gray : Color(hue: 1, saturation: 0.5*Double(amountOfHeat), brightness: 1))
            .frame(width: size, height: size)
            .offset(x: offsetX, y: offsetY)
            .onAppear {
                startJiggling()
            }
            .onChange(of: amountOfHeat) { newValue in
                if newValue != 0 {
                    startJiggling()
                } else {
                    stopJiggling()
                }
            }
            .dropDestination(for: String.self) { items, location in
                let addHeat: Bool = items.first == "add"
                let removeHeat: Bool = items.first == "remove"
                
                if amountOfHeat < 2 && addHeat {
                    amountOfHeat += 1
                    return true
                } else if removeHeat && amountOfHeat > 0 {
                    amountOfHeat -= 1
                    return true
                } else {
                    return false
                }
            } isTargeted: { isTargeted in
                if isTargeted {
                    size = 50
                } else {
                    size = 20
                }
            }

    }
    
    func startJiggling() {
        withAnimation(Animation.easeInOut(duration: 0.2).repeatForever(autoreverses: true)) {
            offsetX = CGFloat.random(in: -10...10) * CGFloat(amountOfHeat) * 0.7
            offsetY = CGFloat.random(in: -10...10) * CGFloat(amountOfHeat) * 0.7
        }
    }
    
    func stopJiggling() {
        withAnimation {
            offsetX = 0
            offsetY = 0
        }
    }
}

#Preview {
    VStack {
        AtomView(amountOfHeat: .constant(0))
        Spacer()
        AtomView(amountOfHeat: .constant(1))
        Spacer()
        AtomView(amountOfHeat: .constant(2))
    }
    .padding(100)
}
