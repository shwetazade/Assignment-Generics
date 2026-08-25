import Foundation

// Q) 5.1 Generic findMaximum function

func findMaximum<T: Comparable>(_ array: [T]) -> T {
    var maximum = array[0]
    for element in array {
        if element > maximum {
            maximum = element
        }
    }
    return maximum
}
