//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-19.
//

import SwiftUI

struct Page2View: View {
    @Environment(\.horizontalSizeClass) var HSizeClass
    //this is totally just for IPad mini in portrait mode:
    var isReduceWidth: Bool
    var continueAction: () -> Void
    
    @State private var isBox1Visible: Bool = true
    @State private var isBox2Visible: Bool = false
    @State private var isBox3Visible: Bool = false
    
    var onLastBoxAppear: () -> Void
    
    var body: some View {
        ReemittedHeatView()
            .overlay(
                // experimented with different methods to hide the view  Don't know if one is better than the other
                VStack {
                    if isBox1Visible {
                        TextBoxView(onContinue: {
                            withAnimation(.default) {
                                isBox1Visible = false
                                isBox2Visible = true
                                isBox3Visible = false
                            }
                        }, text: "Most people would probably answer that we get energy from the sun. But that's not entirely true. In fact, if we were to have a net gain of energy from the sun, the Earth would heat up indefinitely.", frameWidth: HSizeClass == .regular ? 450 : 350)
                        .offset(x: HSizeClass == .regular ? (isReduceWidth ? -150 : -250) : 0, y: -300)
                        .transition(.opacity)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .background(Color.clear)
            )
            .overlay {
                TextBoxView(onContinue: {
                    withAnimation(.default) {
                        isBox1Visible = false
                        isBox2Visible = false
                        isBox3Visible = true
                    }
                    onLastBoxAppear()
                }, text: "That's why the Earth actually radiates as much energy as it gets from the Sun.", frameWidth: HSizeClass == .regular ? 450 : 350)
                .offset(x: HSizeClass == .regular ? 150 : 0, y: -200)
                .opacity(isBox2Visible ? 1 : 0)
            }
            .overlay {
                TextBoxView(onContinue: {
                    continueAction()
                    
                    withAnimation(.default) {
                        //Show all boxes if user wants to read them again
                        isBox1Visible = true
                        isBox2Visible = false
                        isBox3Visible = false
                    }
                }, text: "If we take a closer look we see something interesting. Earth recives a few high energy photons from the sun but reemits much more low energy photons towards space. The total amount of energy recived is the same as the total amount of energy emitted, but the incoming energy is much more \"concentrated\". That's the basis of Entropy", frameWidth: HSizeClass == .regular ? 650 : 350)
                    .offset(y: 250)
                    .opacity(isBox3Visible ? 1 : 0)
                
                
            }
            
    }
}

#Preview {
    ScrollView {
        Page2View(isReduceWidth: false, continueAction: {}, onLastBoxAppear: {})
            .padding(600)
    }
    .ignoresSafeArea()
}
