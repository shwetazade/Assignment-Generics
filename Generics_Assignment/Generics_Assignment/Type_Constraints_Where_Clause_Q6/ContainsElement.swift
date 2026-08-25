import Foundation

// Q) 6.1 Generic ContainsElement function using where clause

func containsElement<T>(_ array: [T], element: T) -> Bool where T: Equatable {

    for item in array {
        if item == element {
            return true
        }
    }

    return false
}
