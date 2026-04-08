//
//  SwiftUIView.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-20.
//

import SwiftUI
import Charts

struct ChartView: View {
    var currentNumberOfAtoms: Int
    var currentNumberOfenergy: Int
    @Binding var totalNumberOfEnergy: Int
    @State private var result: [Int: Double] = [:]

    var body: some View {
        Chart {
            ForEach(result.sorted(by: { $0.key < $1.key }), id: \.key) { r in
                BarMark(x: .value("Amount \"energy\"", r.key), y: .value("Probability", r.value), width: .automatic)
                    .foregroundStyle(r.key > currentNumberOfenergy ? .red : .blue)
                    
            }
        }
        .chartXScale(domain: [0, result.count])
        .chartYScale(domain: [0, (result.map {$0.value}.max() ?? 1)])
        .chartXAxisLabel(alignment: .top) {
            Text(String(format: "%.2f", determineHeatFlowProbability()) + "% chance heat flows into this block of atoms")
                .font(.headline)
        }
        .onAppear {
            result = energyDistribution(N: currentNumberOfAtoms, E: totalNumberOfEnergy)
            print("result is: \(result)")
        }
        .onChange(of: totalNumberOfEnergy) { newValue in
            result = energyDistribution(N: currentNumberOfAtoms, E: totalNumberOfEnergy)
        }
    }
    
    func determineHeatFlowProbability() -> Double {
        let sumOfProbailityOverCurrentValue = result.filter {$0.key > currentNumberOfenergy}.map {$0.value}.reduce(0, +)
        let sumOfAllProbailities = result.map {$0.value}.reduce(0, +)
        
        let probability: Double = (sumOfProbailityOverCurrentValue * 100) / sumOfAllProbailities
        
        print("Did update probabilities with values: \(sumOfAllProbailities) : \(sumOfProbailityOverCurrentValue) : \(probability)")
        return probability
    }
}

#Preview {
    ChartView(currentNumberOfAtoms: 8, currentNumberOfenergy: 7, totalNumberOfEnergy: .constant(14))
}
