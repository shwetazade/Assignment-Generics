import Foundation

// Q) 8.3 Any and Some implementation
// Use `some` when the specific type needs to be preserved.
// Use `any` when only the protocol behavior is important.

let storedValue = 10

// Using some Equatable
func checkSome(_ value: some Equatable) -> Bool {
    if let value = value as? Int {
        return value == storedValue
    }

    return false
}

// Using any Equatable
func checkAny(_ value: any Equatable) -> Bool {
    if let value = value as? Int {
        return value == storedValue
    }

    return false
}
