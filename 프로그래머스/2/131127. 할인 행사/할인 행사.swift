import Foundation

func solution(_ want:[String], _ number:[Int], _ discount:[String]) -> Int {
    // discount 인덱스 범위 조정 - while문 내의 첫 번째 조건문(마지막 날 카운트 추가 조건) 삭제
    var target = discount[0..<9].reduce(into: [String: Int]()) {
        $0[$1, default: 0] += 1
    }
    
    var day = 9
    var register = 0
    
    while day < discount.count {
        target[discount[day], default: 0] += 1  // 마지막 날 카운트 추가
        
        // flags Bool 배열 생성 및 조건 판단 통합 -- allSatisfy로 통합
        if want.indices.allSatisfy({ i in
            (target[want[i]] ?? 0) == number[i]
        }) {
            register += 1
        }
        
        // target 갱신
        let first = discount[day - 9]
        target[first, default: 0] -= 1 // 첫 날 카운트 제거
        
        // 수량이 0인 key-value값 제거 -- 메모리 절약
        if target[first] == 0 {
            target.removeValue(forKey: first)
        }
        
        day += 1 // 마지막 날 갱신
    }
    
    return register
}