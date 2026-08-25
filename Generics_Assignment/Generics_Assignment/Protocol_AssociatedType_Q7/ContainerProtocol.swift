import Foundation

// Q) 7.2 Implementation of protocol associated type for Container protocol and implementing its functionality

// Protocol with an associated type
protocol Container<Item> {
    associatedtype Item

    mutating func add(_ item: Item)
    mutating func remove(at index: Int)
    subscript(index: Int) -> Item { get }
    var count: Int { get }
}

// Concrete implementation using an array
struct MyContainer<T>: Container {

    private var items: [T] = []

    mutating func add(_ item: T) {
        items.append(item)
    }

    mutating func remove(at index: Int) {
        items.remove(at: index)
    }

    subscript(index: Int) -> T {
        return items[index]
    }

    var count: Int {
        return items.count
    }
}
