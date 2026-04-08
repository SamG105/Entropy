//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-20.
//

import SwiftUI

struct CourseView: View {
    @State var isPage2Visible = false
    @State var isPage3Visible = false
    @State var isPage4Visible = false
    
    @Namespace var page1
    @Namespace var page2
    @Namespace var page3
    @Namespace var page4
    
    var body: some View {
        GeometryReader { geo in
            ScrollViewReader { proxy in
                ScrollView {
                    EarthView(continueAction: {
                        isPage2Visible = true
                        // Delay to allow view hierarchy update before scrolling
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            withAnimation(.easeIn(duration: 2)) {
                                proxy.scrollTo(page2, anchor: .top)
                            }
                        }
                        
                    })
                    .id(page1)
                    
                    if isPage2Visible {
                        Page2View(isReduceWidth: geo.size.width < 1000, continueAction: {
                            isPage3Visible = true
                            // Delay to allow view hierarchy update before scrolling
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                withAnimation(.easeIn(duration: 2)) {
                                    proxy.scrollTo(page3, anchor: .center)
                                }
                            }
                        }, onLastBoxAppear: {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                                withAnimation(.easeIn(duration: 1)) {
                                    proxy.scrollTo(page2, anchor: .bottom)
                                }
                            }
                        })
                        .id(page2)
                        .frame(height: 900)
                        .padding(.bottom)
                        
                    }
                    
                    if isPage3Visible {
                        if geo.size.width > 1000 {
                            HStack {
                                Page3View(continueAction: {
                                    isPage4Visible = true
                                    // Delay to allow view hierarchy update before scrolling
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                        withAnimation(.easeIn(duration: 2)) {
                                            proxy.scrollTo(page4, anchor: .center)
                                        }
                                    }
                                })
                                
                            }
                            .padding(.bottom, 200)
                            .id(page3)
                        } else {
                            VStack {
                                Page3View(continueAction: {
                                    isPage4Visible = true
                                    // Delay to allow view hierarchy update before scrolling
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                        withAnimation(.easeIn(duration: 2)) {
                                            proxy.scrollTo(page4, anchor: .center)
                                        }
                                    }
                                })
                                
                            }
                            .padding(.bottom, 200)
                            .id(page3)
                        }
                    }
                    if isPage4Visible {
                        Page4View(onDidPassToNextText: {
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                withAnimation(.easeIn(duration: 1)) {
                                    proxy.scrollTo(page4, anchor: .bottom)
                                }
                            }
                        })
                        .id(page4)
                    }
                }
                .scrollIndicators(.hidden)
                //.padding(.leading) // trying to fix misalignment
            }
        }
    }
}

#Preview {
    CourseView()
}
