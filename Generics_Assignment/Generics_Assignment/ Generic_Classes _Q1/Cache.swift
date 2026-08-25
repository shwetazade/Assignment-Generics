import Foundation

// 1.2) Generic cache that uses a Dictionary to store key-value pairs.
// An array is used to track the order of keys.
// When the cache reaches its capacity, the oldest key is removed.
class Cache<Key: Hashable, Value> {

    private var cache: [Key: Value] = [:]
    private var order: [Key] = []

    private let capacity: Int

    init(capacity: Int) {
        self.capacity = capacity
    }

    func add(key: Key, value: Value) {

        if cache.count >= capacity {
            let keyToRemove = order.removeFirst()
            cache.removeValue(forKey: keyToRemove)
        }

        cache[key] = value
        order.append(key)
    }

    func printCache() {
        print("Cache:")

        for key in order {
            if let value = cache[key] {
                print("\(key): \(value)")
            }
        }
    }
}
