//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-20.
//

import SwiftUI

struct Page3View: View {
    @Environment(\.horizontalSizeClass) var HSizeClass
    @State private var atomEnergy: [Int] = [1,0,1,2,0,0,2,1,0,1,0,2,0,1,1,2]
    @State private var blockSize: CGSize = CGSize(width: 2, height: 4)
    @State private var chartedBlock: Int = 1
    @State private var index: Int = 0
    
    var continueAction: () -> Void
    
    var body: some View {
        //HStack {
            HeatBlockView(gridSize: $blockSize, atomEnergy: $atomEnergy)
            .padding(.vertical)
            
            VStack {
                //Graph of probability distribution
                ChartView(
                    currentNumberOfAtoms: Int(blockSize.width) * Int(blockSize.height),
                    currentNumberOfenergy: currentNumberOfEnerg(inBlock: chartedBlock),
                    totalNumberOfEnergy: Binding(get: {atomEnergy.reduce(0, +)}, set: { _ in})
                )
                .frame(maxWidth: 300 ,idealHeight: 175, maxHeight: 200)
                Picker("Analysed block", selection: $chartedBlock) {
                    Text("Right Block").tag(1)
                    Text("Left Block").tag(2)
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 300)
                
                // Text to explain what's on screen
                TextBoxView(onContinue: {
                    if index < 2 {
                        withAnimation {
                            index += 1
                        }
                    } else if index == 2 {
                        continueAction()
                        index = 0
                    } else {
                        index = 0
                    }
                }, text: texts[index], frameWidth: HSizeClass == .regular ? 500 : 350)
            }
        //}
    }
    
    func currentNumberOfEnerg(inBlock block: Int) -> Int {
       // print("did update energy count in block")
        if block == 1 {
            let Earray = atomEnergy.enumerated().filter{($0.offset % Int(blockSize.width * 2)) < Int(blockSize.width)}.map{$0.element}
            
//            print(Earray.reduce(0, +))
//            print(Binding(get: {atomEnergy.reduce(0, +)}, set: { _ in}))
            return Earray.reduce(0, +)
        } else if block == 2 {
            let Earray = atomEnergy.enumerated().filter{($0.offset % Int(blockSize.width * 2)) > Int(blockSize.width - 1)}.map{$0.element}
//            print(Earray.reduce(0, +))
//            print(Binding(get: {atomEnergy.reduce(0, +)}, set: { _ in}))
            return Earray.reduce(0, +)
        } else {
//            print("Error: Invalid block number")
            return 0
        }
    }
    
    var texts: [String] = [
        "To understand entropy better, let’s use these blocks of atoms. As you can see, certain atoms have energy in them and are shaking. The right block has much more energy than the left block, so if we put them together, we would expect heat to flow from one to the other. You can try this by pressing Play.",
        "As you can see, heat tends to flow from hot to cold, but the opposite isn’t entirely impossible. You might have seen heat flow from cold to hot in the simulation if you were lucky. You can rerun the simulation and change where the heat is using the flame and fire extinguisher to add and remove heat to each atom. ",
        "What you will discover is that it’s not impossible for heat to flow from hot to cold, it’s simply unlikely. Observe the chart to see the probability heat flows into each block from the other one. In real life, objects have much more atoms, on the order of trillions of trillions, so heat flowing from hot to cold is even less likely, hence why we never see it happen. But why is it that heat flows from hot to cold?"
    ]
}

#Preview {
    Page3View(continueAction: {})
}
