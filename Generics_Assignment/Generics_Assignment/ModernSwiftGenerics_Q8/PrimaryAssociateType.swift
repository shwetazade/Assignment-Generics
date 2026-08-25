import Foundation

// Q) 8.4 Implementation for primary associated type

func sum(_ c: some Container<Int>) -> Int {
    var total = 0

    for index in 0..<c.count {
        total += c[index]
    }

    return total
}
