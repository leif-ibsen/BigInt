//
//  KaratsubaTest.swift
//  BigIntTests
//
//  Created by Leif Ibsen on 15/02/2019.
//

import Testing
@testable import BigInt

@Suite struct KaratsubaTest {

    @Test func test1() {
        for _ in 0 ..< 10 {
            let a = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let b = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let p = a * b
            #expect(p == b * a)
            let (q, r) = p.quotientAndRemainder(dividingBy: a)
            #expect(q == b)
            #expect(r == BInt.ZERO)
        }
    }
    
    @Test func test2() {
        for _ in 0 ..< 10 {
            let a = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let p = a ** 2
            let (q, r) = p.quotientAndRemainder(dividingBy: a)
            #expect(q == a)
            #expect(r == BInt.ZERO)
        }
    }
    
    @Test func test3() {
        let b1 = BInt([0xffffffffffffffff]) << (Limbs.KA_THR * 64)
        let b2 = BInt([0x8000000000000000]) << (Limbs.KA_THR * 64)
        #expect(b1 * b1 == (b1 ** 2))
        #expect(b2 * b2 == (b2 ** 2))
        let x = b1 * b2
        #expect(x == b2 * b1)
        let (q1, r1) = x.quotientAndRemainder(dividingBy: b1)
        #expect(q1 == b2)
        #expect(r1 == BInt.ZERO)
        let (q2, r2) = x.quotientAndRemainder(dividingBy: b2)
        #expect(q2 == b1)
        #expect(r2 == BInt.ZERO)
    }

    // Karatsuba and ToomCook must give same result
    @Test func test4() {
        for _ in 0 ..< 10 {
            let a = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let b = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let p = a * b
            let pTC = BInt(a.magnitude.toomCookTimes(b.magnitude))
            #expect(p == pTC)
        }
        for _ in 0 ..< 10 {
            let a = BInt(bitWidth: (Limbs.KA_THR + 1) * 64)
            let p = a ** 2
            let pTC = BInt(a.magnitude.toomCookSquare())
            #expect(p == pTC)
        }
    }

}
