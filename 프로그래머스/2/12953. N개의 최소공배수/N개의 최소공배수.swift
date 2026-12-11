func solution(_ arr:[Int]) -> Int {
    // lcm의 함수 시그니처 (_ a: Int, _ b: Int) -> Int 가 reduce의 요구 클로저 타입 (Int, Int) -> Int과 동일하므로 함수 자체를 인자로 전달 가능
    return arr.reduce(1, lcm)
    
    // gcd = gcd(a, gcd(b, c))
    func gcd(_ a: Int, _ b: Int) -> Int {
        return b == 0 ? a : gcd(b, a % b)
    }
    
    // lcm = lcm(a, lcm(b, c))
    func lcm(_ a: Int, _ b: Int) -> Int {
        let gcd = gcd(a, b)
        return (a * b) / gcd
    }
}