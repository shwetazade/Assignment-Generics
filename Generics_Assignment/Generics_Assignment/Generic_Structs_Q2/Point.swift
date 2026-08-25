import Foundation

// Q) 2.1 Implemented generic of type FloatingPoint and calculated euclidean distance
struct Point<T: FloatingPoint> {

    let x: T
    let y: T

    // Calculates the Euclidean distance between two points
    func distance(to point: Point<T>) -> T {

        let xDifference = point.x - self.x
        let yDifference = point.y - self.y

        return (xDifference * xDifference +
                yDifference * yDifference).squareRoot()
    }
}
