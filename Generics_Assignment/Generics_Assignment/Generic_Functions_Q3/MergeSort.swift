import Foundation

// Q) 3.2 Generic merge sort function for Comparable elements
func mergeSort<T: Comparable>(_ array: [T]) -> [T] {

    if array.count <= 1 {
        return array
    }
    let middle = array.count / 2
    let left = Array(array[..<middle])
    let right = Array(array[middle...])
    let sortedLeft = mergeSort(left)
    let sortedRight = mergeSort(right)
    return merge(sortedLeft, sortedRight)
}

// Helper function to merge two sorted arrays
func merge<T: Comparable>(_ left: [T], _ right: [T]) -> [T] {

    var result: [T] = []
    var leftIndex = 0
    var rightIndex = 0

    // Compare elements from both arrays
    while leftIndex < left.count && rightIndex < right.count {
        if left[leftIndex] < right[rightIndex] {
            result.append(left[leftIndex])
            leftIndex += 1
        } else {
            result.append(right[rightIndex])
            rightIndex += 1
        }
    }

    // Add any remaining elements
    result.append(contentsOf: left[leftIndex...])
    result.append(contentsOf: right[rightIndex...])

    return result
}
