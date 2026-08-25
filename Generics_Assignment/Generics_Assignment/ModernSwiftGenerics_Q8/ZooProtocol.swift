import Foundation

// Q) 8.2 Zoo model implementation

// Protocol for animals
protocol Animal {
    func describe() -> String
}

// Dog implementation
struct Dog: Animal {
    func describe() -> String {
        return "Dog: Bark!"
    }
}

// Cat implementation
struct Cat: Animal {
    func describe() -> String {
        return "Cat: Meow!"
    }
}

// Bird implementation
struct Bird: Animal {
    func describe() -> String {
        return "Bird: Chirp!"
    }
}
