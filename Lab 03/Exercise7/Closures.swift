// Exercise 7: Closures and Capturing Values

// The makeIncrementer function returns a closure that captures and modifies 'runningTotal'
func makeIncrementer(_ amount: Int) -> () -> Int {
    var runningTotal = 0
    func increment() -> Int {
        runningTotal += amount
        return runningTotal
    }
    return increment
}

// Create an incrementer that adds 10 each time
var incrementByTen = makeIncrementer(10)
print("Incrementing by 10:")
print(incrementByTen())  // Returns 10
print(incrementByTen())  // Returns 20
print(incrementByTen())  // Returns 30

// Create a different incrementer that adds 5 each time
var incrementByFive = makeIncrementer(5)
print("\nIncrementing by 5:")
print(incrementByFive())  // Returns 5

// The two incrementers are independent
print("\nChecking independence of incrementers:")
print("incrementByTen:", incrementByTen())  // Returns 40 (continues from 30)
print("incrementByFive:", incrementByFive()) // Returns 10 (continues from 5)


