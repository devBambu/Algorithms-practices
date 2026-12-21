import Foundation

func solution(_ elements:[Int]) -> Int {
    var sum = elements
    var length = 1
    
    var unique = Set(sum)
    unique.insert(elements.reduce(0, +)) // 최대 길이 수열 합
    
    while length < elements.count - 1 {
        sum = sum.enumerated().map { (offset, num) in
            let i = (offset + length) % elements.count
            return num + elements[i]
        }
        
        sum.forEach { unique.insert($0) }
        length += 1
    }

    return unique.count
}