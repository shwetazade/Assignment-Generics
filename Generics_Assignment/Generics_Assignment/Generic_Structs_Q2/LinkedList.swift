import Foundation

// Q) 2.2  Implemented Generic LinkedList that supports inserting, deleting, and searching for elements. Element conforms to Equatable so that elements can be compared during search and deletion.
struct LinkedList<Element: Equatable> {

    class Node {
        var value: Element
        var next: Node?

        init(_ value: Element) {
            self.value = value
        }
    }

    private var head: Node?

    // Insert at the end
    mutating func insert(_ value: Element) {
        let newNode = Node(value)

        if head == nil {
            head = newNode
            return
        }
        var current = head

        while current?.next != nil {
            current = current?.next
        }

        current?.next = newNode
    }

    // Delete an element
    mutating func delete(_ value: Element) {
        if head?.value == value {
            head = head?.next
            return
        }
        var current = head

        while let next = current?.next {
            if next.value == value {
                current?.next = next.next
                return
            }
            current = next
        }
    }

    // Search for an element
    func search(_ value: Element) -> Element? {
        var current = head

        while let node = current {
            if node.value == value {
                return node.value
            }

            current = node.next
        }
        return nil
    }

    func printList() {
        var current = head

        while let node = current {
            print(node.value)
            current = node.next
        }
    }
}
