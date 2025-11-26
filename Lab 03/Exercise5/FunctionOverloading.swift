// Exercise 5: Function Overloading

// 1. Function with named parameter
func display(no: Int) {
    print("Function 1 called with Int: \(no)")
}

// 2. Function with different parameter name
func display(anotherNo: Int) {
    print("Function 2 called with anotherNo: \(anotherNo)")
}

// 3. Function with Double parameter
func display(no: Double) {
    print("Function 3 called with Double: \(no)")
}

// 4. Function with unnamed parameter
func display(_ no: Double) {
    print("Function 4 called with unnamed Double: \(no)")
}

// Test the functions
print("Testing function overloading:")
display(no: 42)                // Calls function 1
display(anotherNo: 100)         // Calls function 2
display(no: 3.14)               // Calls function 3
display(4.2)                    // Calls function 4

// The following function would cause a conflict with function 3
// func test(no: Double) -> Double {
//     print("Test function called with: \(no)")
//     return no * 2
// }

