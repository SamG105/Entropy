//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-20.
//

import SwiftUI

struct Page4View: View {
    @Environment(\.horizontalSizeClass) var HSIzeClass
    @State private var isText2Visible = false
    @State private var isText3Visible = false
    
    var onDidPassToNextText: () -> Void
    
    var body: some View {
        VStack {
            Text(texts[0])
                .multilineTextAlignment(.center)
                .padding()
                .font(.title3).bold()
                .padding(.bottom, 100)
            
            if !isText2Visible {
                Button {
                    withAnimation {
                        isText2Visible = true
                    }
                    onDidPassToNextText()
                } label: {
                    Text("Next")
                }
                .buttonStyle(ContinueButtonStyle())
            }
            
            if isText2Visible {
                Text(texts[1])
                    .multilineTextAlignment(.center)
                    .padding()
                    .font(.title3).bold()
                    .padding(.bottom, 100)
            }
            
            if !isText3Visible && isText2Visible {
                Button {
                    withAnimation {
                        isText3Visible = true
                    }
                    onDidPassToNextText()
                } label: {
                    Text("Next")
                }
                .buttonStyle(ContinueButtonStyle())
            }
            
            if isText3Visible {
                Text(texts[2])
                    .multilineTextAlignment(.center)
                    .padding()
                    .font(.title3).bold()
                    .padding(.bottom, 100)
            }
            
        }
        .frame(maxWidth: HSIzeClass == .regular ? 600 : nil)
        .overlay(alignment: .bottom) {
            if isText3Visible {
                Text("""
                     Based on Veritasium’s video on YouTube, July 1, 2023, about entropy.
                     Built by Samuel Guay, V1.2, Feb. 21, 2025
                     """)
                .multilineTextAlignment(.center)
                    .font(.footnote)
            }
        }
    }
    
    var texts: [String] = [
        "Well, that’s because it is much more likely that heat is evenly distributed throughout the two bars when they are in contact. And that’s what entropy is, it’s a measure of how likely the current state of matter is. Having two bars, one hot and one cold, next to each other is very unlikely, so that’s low entropy. And since entropy tends to a high, per the second law of thermodynamics, it’s logical that heat would flow from the hot bar into the cold one as that increases entropy. ",
        "From this, you might conclude that Earth should be all the same temperature. After all, it has existed for an extremely long time, and all matter on Earth is in contact with the rest of the matter. So why do we exist? Well, that comes back to the Sun and what it gives Earth: Entropy. Earth gets a constant flow of low-entropy energy, that is concentrated and can be used to do useful work. Everything that happens on Earth is taking these high-energy photons from the Sun and transforming them into the radiation that Earth reemits to space. Isn’t that cool?",
        "You just learned about entropy, this fundamental concept of the universe that might be responsible for creating all the interesting structures in the universe, including life itself."
    ]
}

#Preview {
    Page4View(onDidPassToNextText: {})
}
