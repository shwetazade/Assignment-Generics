import Foundation

// Q) 6.2 Generic BinarySearch function using where clause

func binarySearch<T>(_ array:[T], element: T) -> Int? where T: Comparable {
    var low = 0
    var high = array.count - 1

    while low <= high {
        let middle = (low + high) / 2

        if array[middle] == element {
            return middle
        } else if array[middle] < element {
            low = middle + 1
        } else {
            high = middle - 1
        }
    }

    return nil
}
