//
//  File.swift
//  Entropy
//
//  Created by Samuel Guay on 2025-02-20.
//

import Foundation

// Function to count ways to distribute E energies among N atoms with max 2 per atom
func countWays(E: Int, N: Int) -> Int {
    if E < 0 || N < 0 { return 0 }
    if E == 0 { return 1 }
    if N == 0 { return 0 }
    
    // Recurrence relation:
    // - Give 0 energy to an atom, distribute E among (N-1)
    // - Give 1 energy to an atom, distribute (E-1) among (N-1)
    // - Give 2 energies to an atom, distribute (E-2) among (N-1)
    return countWays(E: E, N: N-1) + countWays(E: E-1, N: N-1) + countWays(E: E-2, N: N-1)
}

// Compute probability distribution of energies in one block
func energyDistribution(N: Int, E: Int) -> [Int: Double] {
    var distribution: [Int: Double] = [:]
    let totalWays = countWays(E: E, N: 2*N)
    
    for k in 0...E {
        let waysBlock1 = countWays(E: k, N: N)
        let waysBlock2 = countWays(E: E-k, N: N)
        
        distribution[k] = (Double(waysBlock1 * waysBlock2) / Double(totalWays))
    }
    
    return distribution
}


