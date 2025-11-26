// Exercise 6: Higher-Order Functions

// Define the function type that takes two Ints and returns a Double
typealias Operation = (Int, Int) -> Double

// Basic arithmetic functions
func add(no1: Int, no2: Int) -> Double {
    return Double(no1 + no2)
}

func mul(no1: Int, no2: Int) -> Double {
    return Double(no1 * no2)
}

func div(no1: Int, no2: Int) -> Double {
    guard no2 != 0 else { return .nan } // Handle division by zero
    return Double(no1) / Double(no2)
}

func sub(no1: Int, no2: Int) -> Double {
    return Double(no1 - no2)
}

// Higher-order function that takes an operation and two numbers
func calcFunc(_ operation: Operation, no1: Int, no2: Int) -> Double {
    return operation(no1, no2)
}

// Test the functions
print("Testing higher-order functions:")
print("10 + 20 =", calcFunc(add, no1: 10, no2: 20))
print("10 * 20 =", calcFunc(mul, no1: 10, no2: 20))
print("10 / 20 =", calcFunc(div, no1: 10, no2: 20))
print("10 - 20 =", calcFunc(sub, no1: 10, no2: 20))

// Additional test cases
print("\nAdditional test cases:")
print("5 + 3 =", calcFunc(add, no1: 5, no2: 3))
print("5 * 3 =", calcFunc(mul, no1: 5, no2: 3))
print("5 / 0 =", calcFunc(div, no1: 5, no2: 0)) // Should print "nan" (not a number)
