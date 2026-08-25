import Foundation

// Q) 5.2 Generic dotProduct function of two arrays

func dotProduct<T: Numeric>(_ array1: [T], _ array2: [T]) -> T {

    // Both arrays have the same length
    precondition(array1.count == array2.count, "Arrays must have the same length")

    var result: T = 0

    for i in 0..<array1.count {
        result += array1[i] * array2[i]
    }

    return result
}

