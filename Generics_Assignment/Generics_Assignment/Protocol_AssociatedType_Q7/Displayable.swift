import Foundation

// Q) 7.1 Implementation of protocol associated type for display value

protocol Displayable {
    associatedtype Value

    func display(_ value: Value)
}

struct StringDisplay: Displayable {
    typealias Value = String

    func display(_ value: String) {
        print("String: \(value)")
    }
}

struct IntDisplay: Displayable {
    typealias Value = Int

    func display(_ value: Int) {
        print("Integer: \(value)")
    }
}
