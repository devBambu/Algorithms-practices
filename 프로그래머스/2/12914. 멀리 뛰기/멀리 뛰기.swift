func solution(_ n:Int) -> Int {
    if n <= 2 { return n } // n이 2 이하일 경우 빠른 종료
    
    // 아래 초기값들은 효진이가 2번째 칸에 도달했을 때를 기준으로 함.
    var prev = 1 // 초기값: 1번째 칸에 도달하는 경우의 수 (1) - 1가지
    var result = 2 // 초기값: 2번째 칸에 도달하는 경우의 수 (1, 1), (2) - 2가지
    
    // 빠른 종료를 했으므로 target 칸 3부터 시작
    for _ in 2..<n {        
        let sum = prev + result
        prev = result
        result = sum % 1234567
    }
    
    return result
}