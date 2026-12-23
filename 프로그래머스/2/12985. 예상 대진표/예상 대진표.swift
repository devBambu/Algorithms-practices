import Foundation

func solution(_ n:Int, _ a:Int, _ b:Int) -> Int
{
    var (players, a, b) = (n, a, b)
    var round = 0
    
    while players > 1 {
        let half = players / 2
        
        // a와 b가 게임을 하게 되는 경우
        if (abs(a - b) == 1) && ([a, b].max()! % 2 == 0) {
            return round + 1
        } else if (a <= half) == (b <= half) { // a와 b가 같은 블럭에 있을 경우
            players = half
            round += 1
            
            a = a % 2 == 0 ? a / 2 : (a + 1) / 2
            b = b % 2 == 0 ? b / 2 : (b + 1) / 2
        } else { // a와 b가 다른 블럭에 있을 경우
            return Int(log2(Double(players)))
        }
    }
    
    return 1
}