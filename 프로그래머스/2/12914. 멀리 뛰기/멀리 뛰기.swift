func solution(_ n:Int) -> Int {
    if n <= 2 { return n }
    
    var prev = 1
    var result = 2
    
    // 뛸 수 있는 칸 수는 1 아니면 2
    for _ in 2..<n {        
        let sum = prev + result
        prev = result
        result = sum % 1234567
    }
    
    return result
}