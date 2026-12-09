func solution(_ n:Int) -> Int {
    var prev = 0
    var result = 0
    
    // 뛸 수 있는 칸 수는 1 아니면 2
    for _ in 0..<n {
        if result == 0 || prev == 0 {
            prev = result
            result += 1
            continue
        }
        
        let sum = prev + result
        prev = result
        result = sum % 1234567
    }
    
    return result
}