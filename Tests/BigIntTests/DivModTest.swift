//
//  DivModTest.swift
//  XBigIntegerTests
//
//  Created by Leif Ibsen on 11/12/2018.
//

import Testing
@testable import BigInt

@Suite struct DivModTest {

    func doTest1(_ bw1: Int, _ bw2: Int) {
        let x1 = BInt(bitWidth: bw1)
        let x2 = BInt(bitWidth: bw2) + BInt.ONE
        doTest2(x1, x2)
    }

    func doTest2(_ x1: BInt, _ x2: BInt) {
        let r1 = x1 % x2
        let q1 = x1 / x2
        #expect(x1 == x2 * q1 + r1)
        #expect(r1.abs < x2.abs)
        #expect(r1.isZero || r1.isNegative == x1.isNegative)
        let (q2, r2) = x1.quotientAndRemainder(dividingBy: x2)
        #expect(q1 == q2)
        #expect(r1 == r2)
        var q3 = BInt.ZERO
        var r3 = BInt.ZERO
        x1.quotientAndRemainder(dividingBy: x2, &q3, &r3)
        #expect(q1 == q3)
        #expect(r1 == r3)
        #expect(x1.mod(Int.min) == x1.mod(BInt(Int.min)).asInt()!)
    }

    func doTest5(_ x1: BInt, _ x2: Int) {
        let (q1, r1) = x1.quotientAndRemainder(dividingBy: x2)
        let (q2, r2) = x1.quotientAndRemainder(dividingBy: BInt(x2))
        #expect(q1 == q2)
        #expect(r1 == r2.asInt()!)
        #expect(x1 / x2 == x1 / BInt(x2))
        #expect(x1 % x2 == x1 % BInt(x2))
        #expect(x1.mod(x2) == x1.mod(BInt(x2)).asInt()!)
    }

    @Test func test1() {
        doTest1(30, 20)
        doTest1(30, 120)
        doTest1(130, 20)
        doTest1(130, 120)
        doTest2(BInt.ONE << 512 - 1, BInt.ONE)
        doTest2(BInt.ONE << 512 - 1, BInt.ONE << 512 - 1)
        doTest2(BInt.ONE << 512, BInt.ONE)
        doTest2(BInt.ONE << 512, BInt.ONE << 512 - 1)
    }

    @Test func test2() {
        #expect(BInt(7) % BInt(4) == BInt(3))
        #expect(BInt(-7) % BInt(4) == BInt(-3))
        #expect(BInt(7) % BInt(-4) == BInt(3))
        #expect(BInt(-7) % BInt(-4) == BInt(-3))
        #expect(BInt(7) % 4 == BInt(3))
        #expect(BInt(-7) % 4 == BInt(-3))
        #expect(BInt(7) % (-4) == BInt(3))
        #expect(BInt(-7) % (-4) == BInt(-3))
        #expect(BInt(7).mod(BInt(4)) == BInt(3))
        #expect(BInt(-7).mod(BInt(4)) == BInt(1))
        #expect(BInt(7).mod(BInt(-4)) == BInt(3))
        #expect(BInt(-7).mod(BInt(-4)) == BInt(1))
        #expect(BInt(7).mod(4) == 3)
        #expect(BInt(-7).mod(4) == 1)
        #expect(BInt(7).mod(-4) == 3)
        #expect(BInt(-7).mod(-4) == 1)
        #expect(BInt(8).mod(4) == 0)
        #expect(BInt(-8).mod(4) == 0)
        #expect(BInt(8).mod(-4) == 0)
        #expect(BInt(-8).mod(-4) == 0)
        doTest2(BInt(7), BInt(4))
        doTest2(BInt(-7), BInt(4))
        doTest2(BInt(7), BInt(-4))
        doTest2(BInt(-7), BInt(-4))
        doTest2(BInt(8), BInt(4))
        doTest2(BInt(-8), BInt(4))
        doTest2(BInt(8), BInt(-4))
        doTest2(BInt(-8), BInt(-4))
        doTest2(BInt(Limbs(repeating: UInt64.max, count: 50)), BInt(Limbs(repeating: UInt64.max, count: 35)))
    }
    
    @Test func test3() {
        #expect(BInt(0) / BInt(7) == BInt.ZERO)
        #expect(-BInt(0) / BInt(7) == BInt.ZERO)
        #expect(BInt(0) / BInt(-7) == BInt.ZERO)
        #expect(-BInt(0) / BInt(-7) == BInt.ZERO)
        #expect(BInt(7) % BInt(7) == BInt.ZERO)
        #expect(BInt(-7) % BInt(7) == BInt.ZERO)
        #expect(BInt(7) % BInt(-7) == BInt.ZERO)
        #expect(BInt(-7) % BInt(-7) == BInt.ZERO)
        #expect(BInt(7) % 7 == BInt.ZERO)
        #expect(BInt(-7) % 7 == BInt.ZERO)
        #expect(BInt(7) % (-7) == BInt.ZERO)
        #expect(BInt(-7) % (-7) == BInt.ZERO)
    }
    
    @Test func test4() {
        // a BInt modulo an Int
        for _ in 0 ..< 100 {
            let x = BInt(bitWidth: 1000)
            let m = x.magnitude[0] == 0 ? 1 : Int(x.magnitude[0] & 0x7fffffffffffffff)
            #expect(x.mod(m) == x.mod(BInt(m)).asInt()!)
            #expect(x.mod(-m) == x.mod(-BInt(m)).asInt()!)
        }
    }
    
    @Test func test5() {
        let x = BInt(bitWidth: 1000)
        doTest5(x, 1)
        doTest5(x, -1)
        doTest5(x, 10)
        doTest5(x, -10)
        doTest5(x, Int.max)
        doTest5(x, Int.max - 1)
        doTest5(x, Int.min)
        doTest5(x, Int.min + 1)
    }
    
}
