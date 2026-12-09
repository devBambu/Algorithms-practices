func solution(_ n:Int) -> Int {
    var prev = 0
    var result = 0
    
    // 뛸 수 있는 칸 수는 1 아니면 2
    for target in 1...n {
        if result == 0 || prev == 0 {
            prev = result
            result += 1
            continue
        }
        
        let temp = result
        
        result = (prev + result) % 1234567 // result 갱신
        prev = temp // prev 갱신
    }
    
    return result
}