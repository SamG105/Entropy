import SwiftUI


struct HeatBlockView: View {
    @State private var blockSeparation: CGFloat = 50
    @State private var isSimulatingHeatMovement: Bool = false
    @Binding var gridSize: CGSize
    @Binding var atomEnergy: [Int]
    
    var body: some View {
        VStack {
            //MARK: View
            HStack(spacing: blockSeparation) {
                AtomBlockView(gridSize: gridSize, atomEnergy: $atomEnergy.enumerated().filter{($0.offset % Int(gridSize.width * 2)) < Int(gridSize.width)}.map{$0.element})
                    .frame(width: (100/gridSize.width + 40) * gridSize.width, height: (100/gridSize.width + 40) * gridSize.height)
                    
                
                AtomBlockView(gridSize: gridSize,
                              atomEnergy: $atomEnergy.enumerated()
                                        .filter{($0.offset % Int(gridSize.width * 2)) > Int(gridSize.width - 1)}
                                        .map{$0.element}
                )
                    .frame(width: (100/gridSize.width + 40) * gridSize.width, height: (100/gridSize.width + 40) * gridSize.height)
                
            }
            .onAppear {
                Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
                    DispatchQueue.main.async {
                        if isSimulatingHeatMovement {
                            withAnimation(.easeInOut(duration: 0.5)) {
                                moveEnergy()
                            }
                        } else {
                            //timer.invalidate() // Stop the timer when simulation stops
                        }
                    }
                }
            }
            //MARK: Toolbar
            HStack {
                //Button to move the blocks closer and start moving energy
                Button("Play", systemImage: "play.fill") {
                    blockSeparation = 0
                    isSimulatingHeatMovement = true
                }
                .buttonStyle(.bordered).tint(.blue)
                //Button to move the blocks appart and stop moving energy
                Button("Stop", systemImage: "stop.fill") {
                    blockSeparation = 100
                    isSimulatingHeatMovement = false
                }
                .buttonStyle(.bordered).tint(.blue)
                
                Button {
                    // No action when dragging starts
                } label: {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.red)
                }
                .buttonStyle(.bordered)
                .draggable("add")
                .tint(.blue)
                
                
                Button {
                    // No action when dragging starts
                } label: {
                    Image(systemName: "fire.extinguisher.fill")
                        .foregroundStyle(.blue)
                }
                .buttonStyle(.bordered)
                .draggable("remove")
                .tint(.blue)
            }
            .font(.title2)
        }
    }
    func moveEnergy() {
        var newAtomEnergy = atomEnergy
        let width = Int(gridSize.width) * 2
        let height = Int(gridSize.height)
        
        for i in atomEnergy.indices.shuffled() {
            let row = i / width
            let col = i % width
            let neighbours = [
                (row - 1, col), // up
                (row + 1, col), // down
                (row, col - 1), // left
                (row, col + 1), // right
                (row, col) // stay in place
            ].shuffled()
            
            for (newRow, newCol) in neighbours {
                let newIndex = newRow * width + newCol
                if newRow >= 0, newRow < height, newCol >= 0, newCol < width, newAtomEnergy[newIndex] < 2, newAtomEnergy[i] > 0{
                    newAtomEnergy[i] -= 1
                    newAtomEnergy[newIndex] += 1
                    break
                }
            }
        }
        //Debug
//        var sumOfEnergy: Int = 0
//        for i in atomEnergy {
//            sumOfEnergy += i
//        }
//        print(sumOfEnergy)
        withAnimation(.linear(duration: 0.5)) {
            atomEnergy = newAtomEnergy
        }
    }
}
func generateStartingAtomEnergy(OfSize arraySize: Int) -> [Int] {
    var outputArray: [Int] = []
    for _ in 0..<arraySize{
        outputArray.append(Int.random(in: 0..<3))
    }
    return outputArray
}
