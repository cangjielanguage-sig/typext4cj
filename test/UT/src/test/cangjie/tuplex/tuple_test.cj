/*
 * Copyright © 2024 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

// tuple_test

// ----------------------------------------------------------------

package typext4cj_ut.tuplex

import std.unittest.testmacro.*

// ----------------------------------------------------------------

/**
 * TupleTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/09
 */
@Test
public class TupleTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testTuple() {
        let (x, y): Tuple<Int64, String> = (9527, "ZHOUxingxing")

        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
    }

    @TestCase
    public func testStringTuple() {
        let (x, y): StringTuple = ("9527", "ZHOUxingxing")

        @Assert("9527", x)
        @Assert("ZHOUxingxing", y)
    }

    @TestCase
    public func testTripleTuple() {
        let (x, y, z): TripleTuple<Int64, String, Float64> = (9527, "ZHOUxingxing", 8848.88f64)

        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
        @Assert(8848.88f64, z)
        @Assert(8848.880000, z)
    }

    @TestCase
    public func testQuadraTuple() {
        let (u, x, y, z): QuadraTuple<String, Int64, String, Float64> = ("Hello, Cangjie!", 9527, "ZHOUxingxing",
            8848.88f64)

        @Assert("Hello, Cangjie!", u)
        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
        @Assert(8848.88f64, z)
        @Assert(8848.880000, z)
    }

    @TestCase
    public func testPentaTuple() {
        let (u, v, x, y, z): PentaTuple<String, (Int64), Int64, String, Float64> = ("Hello, Cangjie!", (10086), 9527,
            "ZHOUxingxing", 8848.88f64)

        @Assert("Hello, Cangjie!", u)
        @Assert((10086), v)
        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
        @Assert(8848.88f64, z)
        @Assert(8848.880000, z)
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testInt8Tuple() {
        let (x, y): Int8Tuple = (13i8, 14i8)

        @Assert(13i8, x)
        @Assert(14i8, y)
    }

    @TestCase
    public func testInt16Tuple() {
        let (x, y): Int16Tuple = (128i16, 255i16)

        @Assert(128i16, x)
        @Assert(255i16, y)
    }

    @TestCase
    public func testInt32Tuple() {
        let (x, y): Int32Tuple = (-512i32, 1024i32)

        @Assert(-512i32, x)
        @Assert(1024i32, y)
    }

    @TestCase
    public func testInt64Tuple() {
        let (x, y): Int64Tuple = (-1723297830482i64, 1723297830482i64)

        @Assert(-1723297830482i64, x)
        @Assert(1723297830482i64, y)
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testUInt8Tuple() {
        let (x, y): UInt8Tuple = (13u8, 14u8)

        @Assert(13u8, x)
        @Assert(14u8, y)
    }

    @TestCase
    public func testUInt16Tuple() {
        let (x, y): UInt16Tuple = (128u16, 255u16)

        @Assert(128u16, x)
        @Assert(255u16, y)
    }

    @TestCase
    public func testUInt32Tuple() {
        let (x, y): UInt32Tuple = (512u32, 1024u32)

        @Assert(512u32, x)
        @Assert(1024u32, y)
    }

    @TestCase
    public func testUInt64Tuple() {
        let (x, y): UInt64Tuple = (1723297830482u64, 1723297948501u64)

        @Assert(1723297830482u64, x)
        @Assert(1723297948501u64, y)
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testIntTuple() {
        let (x, y): IntTuple = (-1723297830482i64, 1723297830482i64)

        @Assert(-1723297830482i64, x)
        @Assert(1723297830482i64, y)
    }

    @TestCase
    public func testUIntTuple() {
        let (x, y): UIntTuple = (1723297830482u64, 1723297948501u64)

        @Assert(1723297830482u64, x)
        @Assert(1723297948501u64, y)
    }
}
