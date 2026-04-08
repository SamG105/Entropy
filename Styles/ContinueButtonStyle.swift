//
//  File.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct ContinueButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) var colorScheme
    
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            if #available(iOS 18.0, *) {
                Image(systemName: "chevron.down.2")
                    .symbolEffect(.wiggle.byLayer, options: .repeat(.periodic))
            } else {
                // Fallback on earlier versions
                Image(systemName: "chevron.down.2")
            }
            
            configuration.label
        }
        .font(.title2)
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.ultraThinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(color:colorScheme == .dark ? Color.white.opacity(0.5) : .black.opacity(0.2), radius: 10, x: 0, y: 5)
        .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
        .animation(.easeOut(duration: 0.2), value: configuration.isPressed)
        //.tint(.accentColor)
    }
    
}



#Preview("Button", body: {
    Button {
        print("continued")
        
    } label: {
        Text("Continue")
    }
    .buttonStyle(ContinueButtonStyle())

})
