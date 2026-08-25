import Foundation

// Q) 4.1 Generic MyOptional enum

enum MyOptional<Wrapped> {

    case some(Wrapped)
    case none

    func map<T>(_ transform: (Wrapped) -> T) -> MyOptional<T> {

        switch self {
        case .some(let value):
            return .some(transform(value))

        case .none:
            return .none
        }
    }
}
