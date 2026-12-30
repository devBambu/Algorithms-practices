import Foundation

func solution(_ s:String) -> Int {
    let brackets = s.map { String($0) }
    var count = 0
    
    for i in brackets.indices {
        var stack = [String]()
        
        guard !["]", ")", "}"].contains(brackets[i]) else { continue }
        
        for num in brackets.indices {
            let j = (i + num) % brackets.count
            
            let target = (stack.last ?? "") + brackets[j]
            
            if ["[]", "()", "{}"].contains(target) {
                stack.popLast()
            } else {
                stack.append(brackets[j])
            }
        }
        
        count += stack.isEmpty ? 1 : 0
    }
    return count
}