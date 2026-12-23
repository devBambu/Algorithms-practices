import Foundation

func solution(_ n:Int, _ a:Int, _ b:Int) -> Int
{
    var (players, a, b) = (n, a, b)
    var round = 0

    while a != b {
        let half = players / 2
        
        if (a <= half) == (b <= half) { // a와 b가 같은 블럭에 있을 경우
            round += 1
            players = half
            
            a = (a + 1) / 2
            b = (b + 1) / 2
        } else { // a와 b가 다른 블럭에 있을 경우
            return Int(log2(Double(players)))
        }
    }
    
    return round
}