//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct textBoxContent {
    var text: String
    var pointersPosition: [CGPoint]
    var textBoxOffset: CGSize
}

struct TextBoxView: View {
    @Environment(\.colorScheme) var colorScheme
    var onContinue: () -> Void
    var text: String
    var frameWidth: CGFloat
    
    var body: some View {
        VStack(alignment: .trailing) {
            Text(text)
                .multilineTextAlignment(.center)
                .font(.title3).bold()
            
            Button {
                onContinue()
            } label: {
                HStack {
                    Text("Next")
                    
                    Image(systemName: "chevron.forward")
                }
                .font(.title2)
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                //.padding(.top, -10)
                
            }
            .shadow(color: colorScheme == .dark ? Color.white.opacity(0.2) : .black.opacity(0.2), radius: 10, x: 0, y: 5)
            .tint(colorScheme == .dark ? .white : .black)
            
        }
        .padding()
        .background(Material.ultraThick)
        .clipShape(RoundedRectangle(cornerRadius: 35))
        .frame(width: frameWidth)
        .fixedSize(horizontal: false, vertical: true)
    }
}



#Preview {
    TextBoxView(onContinue: {}, text: "Most people would probably answer that we get energy from the sun. But that's not entirely true. In fact, if we were to have a net gain of energy from the sun, The earth would heat up indefinitly.", frameWidth: 350)
}
