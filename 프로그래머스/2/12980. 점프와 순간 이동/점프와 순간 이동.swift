import Foundation

func solution(_ n:Int) -> Int {
    // 점프: 이동 칸 수만큼 배터리 소모
    // 순간이동: (현재까지 온 거리) x 2 의 위치로 이동
    // return: 최소 건전지 사용량

    var k = 0 // 건전지 사용량
    var target = n
    
    while target > 0 {
        if target % 2 == 0 {
            target = target / 2
        } else {
            target -= 1
            k += 1
        }
    }
    
    return k
}