// Exercise 4: String Manipulation Functions

// 1. Function to find shortest and longest string in an array
func findShortestAndLongest(from strings: [String]) -> (shortest: String, longest: String)? {
    guard !strings.isEmpty else { return nil }
    
    var shortest = strings[0]
    var longest = strings[0]
    
    for str in strings {
        if str.count < shortest.count {
            shortest = str
        }
        if str.count > longest.count {
            longest = str
        }
    }
    
    return (shortest, longest)
}

// 2. Function using inout parameters
func findShortestAndLongest(inout shortest: String, inout longest: String, from strings: [String]) {
    guard !strings.isEmpty else { return }
    
    shortest = strings[0]
    longest = strings[0]
    
    for str in strings {
        if str.count < shortest.count {
            shortest = str
        }
        if str.count > longest.count {
            longest = str
        }
    }
}

// 3. Function using variadic parameters
func findShortestAndLongestVariadic(_ strings: String...) -> (shortest: String, longest: String)? {
    return findShortestAndLongest(from: strings)
}

// Test cases
let testStrings = ["apple", "banana", "kiwi", "strawberry", "pear"]

// Test 1: Using array
if let result = findShortestAndLongest(from: testStrings) {
    print("Using array:")
    print("Shortest: \(result.shortest)")
    print("Longest: \(result.longest)")
}

// Test 2: Using inout parameters
var shortest = ""
var longest = ""
findShortestAndLongest(inoutShortest: &shortest, inoutLongest: &longest, from: testStrings)
print("\nUsing inout parameters:")
print("Shortest: \(shortest)")
print("Longest: \(longest)")

// Test 3: Using variadic parameters
if let result = findShortestAndLongestVariadic("apple", "banana", "kiwi", "strawberry", "pear") {
    print("\nUsing variadic parameters:")
    print("Shortest: \(result.shortest)")
    print("Longest: \(result.longest)")
}
