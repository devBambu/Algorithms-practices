func solution(_ arr:[Int]) -> Int {
    var numbers = arr.sorted(by: <)
    var result = 1
    var num = 2
    
    while !numbers.allSatisfy({ $0 == 1 }) {
        let prev = numbers
        
        numbers = numbers.map { target in 
                    target % num == 0 ? target / num : target
                  }
        
        if prev != numbers {
            result *= num
        } else {
            num += 1
        }
    }
    
    return result
}