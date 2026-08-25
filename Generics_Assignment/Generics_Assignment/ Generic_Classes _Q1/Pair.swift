import Foundation

// 1.1) Implemented Pair generic class and methods which helps to set and retrive data
class Pair<T, U> {
    private var value_1: T
    private var value_2: U

    init(value_1: T, value_2: U) {
        self.value_1 = value_1
        self.value_2 = value_2
    }

    func setValue_1(value: T) {
        value_1 = value
    }

    func setValue_2(value: U) {
        value_2 = value
    }

    func getValue_1() -> T {
        return value_1
    }

    func getValue_2() -> U {
        return value_2
    }
}
