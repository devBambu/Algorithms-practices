import Foundation

func solution(_ want:[String], _ number:[Int], _ discount:[String]) -> Int {
    var target = discount[0..<10].reduce(into: [String: Int]()) {
        $0[$1, default: 0] += 1
    }
    
    var day = 9
    var register = 0
    
    while day < discount.count {
        if target.values.reduce(0, +) != 10 {
            target[discount[day], default: 0] += 1  // 마지막 날 카운트 추가
        }
        
        let flags = (0..<want.count).map { i in
            (target[want[i]] ?? 0) == number[i]
        }
        
        register += flags.allSatisfy { $0 } ? 1 : 0
        
        // target 갱신
        target[discount[day - 9], default: 0] -= 1 // 첫 날 카운트 제거
        day += 1 // 마지막 날 갱신
    }
    
    return register
}