import Foundation

func solution(_ n:Int, _ words:[String]) -> [Int] {
    for (i, word) in words.enumerated() {
        if word.count == 1
        || words.firstIndex(of: word)! != i 
        || ((i != 0) && words[i - 1].last! != word.first!) {
            let num = (i % n) + 1
            let turn = (i / n) + 1
            return [num, turn]
        }
    }
    return [0, 0]
}