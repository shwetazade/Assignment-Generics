import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

       /**  Question 1   **/
        // 1.1) Testing
        print("Q 1.1)")
        let pair = Pair(value_1: 2, value_2: 4)
        print("First value:",pair.getValue_1())
        print("Second value:", pair.getValue_2())
        pair.setValue_1(value: 15)
        pair.setValue_2(value: 30)
        print("First value after set function:",pair.getValue_1())
        print("Second value after set function:", pair.getValue_2())

        // 1.2) Testing LRU Cache
        print("\nQ 1.2)")
        let cache = Cache<Int, String>(capacity: 2)
        cache.add(key: 1, value: "Tea") // Input: Add key 1 with value "Tea"
        cache.add(key: 2, value: "Coffee") // Input: Add key 2 with value "Coffee"
        cache.printCache() // Output - Cache:  1: Tea   2: Coffee
        cache.add(key: 3, value: "Matcha") // Input: Add key 3 with value "Matcha"
        cache.printCache()  // Output - Cache contains 2: Coffee and 3: Matcha. Key 1 is removed because the capacity is 2.

        /**  Question 2   **/
        // 2.1) Testing Euclidean distance
        print("\nQ 2.1)")
        let point1 = Point<Double>(x: 0, y: 0)
        let point2 = Point<Double>(x: 3, y: 4)
        let distance = point1.distance(to: point2)
        print(distance) // Output: 5.0

        // 2.2) Testing LinkedList and its functionality
        print("\nQ 2.2)")
        var linkedList = LinkedList<String>()
        linkedList.insert("Tea")
        linkedList.insert("Coffee")
        linkedList.insert("Matcha")

        // Search for an element
        if let foundElement = linkedList.search("Coffee") {
            print("Element found: \(foundElement)")
        } else {
            print("Element not found")
        }

        // Delete an element
        linkedList.delete("Coffee")
        print("Element deleted: Coffee")

        // Print remaining elements to confirm deletion
        print("Elements after deletion:")
        linkedList.printList()

        /**  Question 3   **/
        // 3.1) Testing generic printArray function
        print("\nQ 3.1)")
        // Input: Array of String values
        let drinks = ["Tea", "Coffee", "Matcha"]
        printArray(drinks)

        // Input: Array of Int values
        let numbers = [1, 2, 3]
        printArray(numbers)

        // 3.2) Testing generic mergeSort function
        print("\nQ 3.2) ")
        let values = [5, 2, 8, 1, 4]
        let sortedNumbers = mergeSort(values)
        print(sortedNumbers)  // Output: [1, 2, 4, 5, 8]

        /**  Question 4   **/
        // 4.1) Testing MyOptional
        print("\nQ 4.1) ")
        let number = MyOptional.some(5)
        let result = number.map { $0 * 2 }
        print(result)       // some(10)

        let empty = MyOptional<Int>.none
        let emptyResult = empty.map { $0 * 2 }
        print(emptyResult)  // none

        // 4.2) Testing MyResult
        print("\nQ 4.2) ")
        let success = MyResult<Int, NSError>.success(10)
        let resultValue = success.map { $0 * 2 }
        print(resultValue) // Output: success(20)

        let failure = MyResult<Int, NSError>.failure(
            NSError(domain: "TestError", code: 1)
        )
        let failedResult = failure.map { $0 * 2 }
        print(failedResult) // Output: failure(Error Domain=TestError Code=1 "(null)")

        /**  Question 5  **/
        // 5.1) Testing findMaximum function
        print("\nQ 5.1) ")
        let array = ["Hey", "Hi", "Hello"]
        let max = findMaximum(array)
        print("Maximum:", max) // Output - "Hi"

        // 5.2) Testing dotProduct function
        print("\nQ 5.2)")
        let array1 = [1, 2, 3]
        let array2 = [4, 5, 6]
        let resultOfDotProduct = dotProduct(array1, array2)
        print("Dot Product:", resultOfDotProduct)

        /** Commenting this out so that other code works as expected
         //Not same length
         let array3 = [1, 2, 3]
         let array4 = [4, 5]
         print("Dot Product:", dotProduct(array3, array4)) // Precondition failed: Arrays must have the same length
         */

        /**  Question 6   **/
        // 6.1) Testing containsElement function using where clause
        print("\nQ 6.1)")
        let arr = [10, 20, 30, 40]
        let op1 = containsElement(arr, element: 30)
        print("Element found:", op1) // Output: true
        let op2 = containsElement(arr, element: 50)
        print("Element found:", op2) // Output: false

        // 6.2) Tetsing Binary serch funciton using where clause
        print("\nQ 6.2)")
        let arr1 = [10, 20, 30, 40, 50]
        let index = binarySearch(arr1, element: 30)
        print("Index:", index ?? -1) // Output: 2
        let notFound = binarySearch(arr1, element: 35)
        print("Index:", notFound ?? -1) // Output: Not found

        /**  Question 7   **/
        // 7.1) Testing generics on Protocol by displaying different type values
        print("\nQ 7.1)")
        let stringDisplay = StringDisplay()
        stringDisplay.display("Hello")
        let intDisplay = IntDisplay()
        intDisplay.display(5)

        // 7.2) Testing Container
        print("\nQ 7.2)")
        var container = MyContainer<Int>()
        container.add(10)
        container.add(20)
        container.add(30)
        print("Count:", container.count)     // Output: 3
        print("Item at index 1:", container[1])  // Output: 20
        container.remove(at: 1)
        print("Count after removal:", container.count) // Output: 2
        print("Remaining:", container[0], container[1]) // Output: 10 30

        /**  Question 8   **/
        // 8.1) Testing modern generics some
        print("\nQ 8.1)")
        let sequence = makeSequence(from: 5)
        print(Array(sequence))  // Output: [1, 2, 3, 4, 5]

        // 8.2) Testing modern generics any
        print("\nQ 8.2)")
        let animals: [any Animal] = [Dog(), Cat(), Bird()]
        for animal in animals {
            print(animal.describe())
        }

       // 8.3) Testing modern generics any and some
        print("\nQ 8.3)")
        print(checkSome(10)) // true
        print(checkSome("Hello")) // false
        print(checkAny(10)) // true
        print(checkAny(20)) // false

        // 8.4) Testing primary associated type
        print("\nQ 8.4)")
        var myContainer = MyContainer<Int>()
        myContainer.add(10)
        myContainer.add(20)
        myContainer.add(30)
        print("Sum:", sum(myContainer)) // Output: Sum: 60
    }
}

