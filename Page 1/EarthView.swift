//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct EarthView: View {
    @Environment(\.horizontalSizeClass) private var HSizeClass
    @State private var isSunBreathing = false
    @State private var isShowingPrompt = false
    @State private var isShowingContinueButton = true
    
    var continueAction: () -> Void
    
    var body: some View {
        VStack(spacing: 50) {
            VStack(spacing: 20) {
                if #available(iOS 18.0, *) {
                    Image(systemName: "sun.max.fill")
                        .symbolRenderingMode(.multicolor)
                        .foregroundStyle(.yellow)
                        .font(.system(size: 180))
                        .symbolEffect(.breathe.byLayer,
                                      options: .speed(0.2).repeat(.continuous),
                                      value: isSunBreathing)
                        .onAppear {
                            isSunBreathing.toggle()
                        }
                        .imageScale(.large)
                        .bold()
                } else {
                    Image(systemName: "sun.max.fill")
                        .symbolRenderingMode(.multicolor)
                        .foregroundStyle(.yellow)
                        .font(.system(size: 180))
                        .imageScale(.large)
                        .bold()
                }
                
                Image(systemName: "globe.americas.fill")
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.green, .blue)
                    .font(.system(size: 180))
                    .imageScale(.medium)
                
                Text("What does the Earth get from the Sun?")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal)
                    
            }
            .padding()
            
            
            
            VStack {
                Text("It might seem like a trivial question, but the answer is actually much more complex than you might think!")
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, HSizeClass == .regular ? 100 : 0)
                    .padding(.bottom)
                
                if isShowingContinueButton {
                    Button {
                        //Button the user taps when sone looking at the view
                        continueAction()
                        
                        //Hide the button as it's no longer usefull
                        withAnimation(.easeOut) {
                            isShowingContinueButton = false
                        }
                        
                    } label: {
                        Text("Continue")
                    }.buttonStyle(ContinueButtonStyle())
                    
                }
            }
            .opacity(isShowingPrompt ? 1 : 0)
        }
        .onAppear {
            isShowingContinueButton = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                withAnimation(.bouncy.speed(0.1)) {
                    isShowingPrompt = true
                }
            }
        }
        .padding()
    }
}

#Preview {
    ScrollView {
        EarthView(continueAction: {}).ignoresSafeArea()
    }
}
