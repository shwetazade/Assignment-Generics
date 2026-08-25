import Foundation

// Q) 4.2 Generic MyResult enum

enum MyResult<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)

    func map<T>(_ transform: (Success) -> T) -> MyResult<T, Failure> {
        switch self {
        case .success(let value):
            return .success(transform(value))
        case .failure(let error):
            return .failure(error)
        }
    }
}
