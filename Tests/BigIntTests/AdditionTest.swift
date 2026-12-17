//
//  AdditionTest.swift
//  BigIntTests
//
//  Created by Leif Ibsen on 17/01/2019.
//

import Testing
@testable import BigInt

@Suite struct AdditionTest {

    @Test func test1() {
        #expect(BInt(7) + BInt(4) == BInt(11))
        #expect(BInt(7) + BInt(-4) == BInt(3))
        #expect(BInt(-7) + BInt(4) == BInt(-3))
        #expect(BInt(-7) + BInt(-4) == BInt(-11))
        #expect(BInt(-7) + BInt(0) == BInt(-7))
        #expect(BInt(7) + BInt(0) == BInt(7))
        #expect(BInt(7) + 4 == BInt(11))
        #expect(BInt(7) + (-4) == BInt(3))
        #expect(BInt(-7) + 4 == BInt(-3))
        #expect(BInt(-7) + (-4) == BInt(-11))
        #expect(BInt(-7) + 0 == BInt(-7))
        #expect(BInt(7) + 0 == BInt(7))
        #expect(7 + BInt(4) == BInt(11))
        #expect(7 + BInt(-4) == BInt(3))
        #expect((-7) + BInt(4) == BInt(-3))
        #expect((-7) + BInt(-4) == BInt(-11))
        #expect((-7) + BInt(0) == BInt(-7))
        #expect(7 + BInt(0) == BInt(7))
        #expect(0 + BInt(7) == BInt(7))
        #expect(0 + BInt(-7) == BInt(-7))
        #expect(0 + BInt(0) == BInt(0))
    }
    
    @Test func test2() {
        var x1 = BInt(7)
        x1 += BInt(4)
        #expect(x1 == BInt(11))
        var x2 = BInt(7)
        x2 += BInt(-4)
        #expect(x2 == BInt(3))
        var x3 = BInt(-7)
        x3 += BInt(4)
        #expect(x3 == BInt(-3))
        var x4 = BInt(-7)
        x4 += BInt(-4)
        #expect(x4 == BInt(-11))
    }

    @Test func test3() {
        for i in 0 ..< 1000 {
            let a = i % 2 == 0 ? BInt(bitWidth: 1000) : -BInt(bitWidth: 1000)
            let b = BInt(bitWidth: 800)
            let n = BInt(bitWidth: 500)
            let ab = a + b
            let an = a * n
            #expect(ab - a == b)
            #expect(ab - b == a)
            #expect(an - a == a * (n - 1))
        }
    }

    @Test func test4() {
        for i in 0 ..< 1000 {
            let a = i % 2 == 0 ? BInt(bitWidth: 1000) : -BInt(bitWidth: 1000)
            var b = a
            for _ in 0 ..< 100 {
                b += a
            }
            #expect(b == a * 101)
        }
    }
    
    func doTest1(_ x: BInt, _ y: Int) {
        #expect(x + y == x + BInt(y))
        #expect((-x) + y == (-x) + BInt(y))
        if y != Int.min {
            #expect(x + (-y) == x + BInt(-y))
            #expect((-x) + (-y) == (-x) + BInt(-y))
        }
    }

    func doTest2(_ x: BInt) {
        doTest1(x, 0)
        doTest1(x, 1)
        doTest1(x, -1)
        doTest1(x, Int.max)
        doTest1(x, Int.min)
        doTest1(x, Int.max - 1)
        doTest1(x, Int.min + 1)
    }

    @Test func test5() {
        doTest2(BInt(bitWidth: 1000))
        doTest2(BInt(0))
        doTest2(BInt(1))
        doTest2(BInt(-1))
        doTest2(BInt(Int.max))
        doTest2(-BInt(Int.max))
        doTest2(BInt(Int.min))
        doTest2(-BInt(Int.min))
    }
}
