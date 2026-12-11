func solution(_ arr:[Int]) -> Int {
    return arr.reduce(1) { result, num in
        lcm(result, num)
    }
    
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