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

// lambda_test

// ----------------------------------------------------------------

package typext4cj_ut.lambdax

import std.unittest.testmacro.*

// ----------------------------------------------------------------

func funcFunction(input: Int64, fx: Function<Int64, String>): String {
    fx(input)
}

func funcSupplier(fx: Supplier<Int64>): Int64 {
    fx()
}

func funcConsumer(input: Int64, fx: Consumer<Int64>): Unit {
    fx(input)
}

// ----------------------------------------------------------------

func funcBiFunction(input1: Int64, input2: String, fx: BiFunction<Int64, String, String>): String {
    fx(input1, input2)
}

func funcDoubleFunction(input: Int64, input2: String, fx: DoubleFunction<Int64, String, String>): String {
    fx(input, input2)
}

func funcTripleFunction(input1: Int64, input2: String, input3: Int64, fx: TripleFunction<Int64, String, Int64, String>): String {
    fx(input1, input2, input3)
}

func funcQuadraFunction(input1: Int64, input2: String, input3: Int64, input4: String,
    fx: QuadraFunction<Int64, String, Int64, String, String>): String {
    fx(input1, input2, input3, input4)
}

func funcPentaFunction(input1: Int64, input2: String, input3: Int64, input4: String, input5: Float64,
    fx: PentaFunction<Int64, String, Int64, String, Float64, String>): String {
    fx(input1, input2, input3, input4, input5)
}

// ----------------------------------------------------------------

func funcBiConsumer(input1: Int64, input2: String, fx: BiConsumer<Int64, String>): Unit {
    fx(input1, input2)
}

func funcDoubleConsumer(input1: Int64, input2: String, fx: DoubleConsumer<Int64, String>): Unit {
    fx(input1, input2)
}

func funcTripleConsumer(input1: Int64, input2: String, input3: Int64, fx: TripleConsumer<Int64, String, Int64>): Unit {
    fx(input1, input2, input3)
}

func funcQuadraConsumer(input1: Int64, input2: String, input3: Int64, input4: String,
    fx: QuadraConsumer<Int64, String, Int64, String>): Unit {
    fx(input1, input2, input3, input4)
}

func funcPentaConsumer(input1: Int64, input2: String, input3: Int64, input4: String, input5: Float64,
    fx: PentaConsumer<Int64, String, Int64, String, Float64>): Unit {
    fx(input1, input2, input3, input4, input5)
}

// ----------------------------------------------------------------

/**
 * FunctionTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/09
 */
@Test
public class FunctionTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testFunction() {
        let funcFunctionRvt = funcFunction(10086) {
            input => input.toString()
        }

        @Assert("10086", funcFunctionRvt)
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testSupplier() {
        let funcSupplierRvt = funcSupplier() {
            10086
        }

        @Assert(10086, funcSupplierRvt)
    }

    @TestCase
    public func testConsumer() {
        funcConsumer(10086) {
            input => @Assert(10086, input)
        }
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testBiFunction() {
        let funcBiFunctionRvt = funcBiFunction(10086, "Hello") {
            input1, input2 => input2 + ", " + input1.toString()
        }

        @Assert("Hello, 10086", funcBiFunctionRvt)
    }

    @TestCase
    public func testDoubleFunction() {
        let funcDoubleFunctionRvt = funcDoubleFunction(10086, "Hello") {
            input1, input2 => input2 + ", " + input1.toString()
        }

        @Assert("Hello, 10086", funcDoubleFunctionRvt)
    }

    @TestCase
    public func testTripleFunction() {
        let funcTripleFunctionRvt = funcTripleFunction(10086, "Hello", 9527) {
            input1, input2, input3 => input2 + ", " + input1.toString() + ", " + input3.toString()
        }

        @Assert("Hello, 10086, 9527", funcTripleFunctionRvt)
    }

    @TestCase
    public func testQuadraFunction() {
        let funcQuadraFunctionRvt = funcQuadraFunction(10086, "Hello", 9527, "Cangjie") {
            input1, input2, input3, input4 => input2 + ", " + input4 + ", " + input1.toString() + ", " +
                input3.toString()
        }

        @Assert("Hello, Cangjie, 10086, 9527", funcQuadraFunctionRvt)
    }

    @TestCase
    public func testPentaFunction() {
        let funcPentaFunctionRvt = funcPentaFunction(10086, "Hello", 9527, "Cangjie", 8848.88f64) {
            input1, input2, input3, input4, input5 => input2 + ", " + input4 + ", " + input1.toString() + ", " +
                input3.toString() + ", " + input5.toString()
        }

        @Assert("Hello, Cangjie, 10086, 9527, 8848.880000", funcPentaFunctionRvt)
    }

    // ----------------------------------------------------------------

    @TestCase
    public func testBiComsumer() {
        funcBiConsumer(10086, "Hello, Cangjie!") {
            input1, input2 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
        }
    }

    @TestCase
    public func testDoubleConsumer() {
        funcDoubleConsumer(10086, "Hello, Cangjie!") {
            input1, input2 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
        }
    }

    @TestCase
    public func testTripleConsumer() {
        funcTripleConsumer(10086, "Hello, Cangjie!", 9527) {
            input1, input2, input3 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
            @Assert(9527, input3)
        }
    }

    @TestCase
    public func testQuadraConsumer() {
        funcQuadraConsumer(10086, "Hello, Cangjie!", 9527, "Action in Cangjie") {
            input1, input2, input3, input4 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
            @Assert(9527, input3)
            @Assert("Action in Cangjie", input4)
        }
    }

    @TestCase
    public func testPentaConsumer() {
        funcPentaConsumer(10086, "Hello, Cangjie!", 9527, "Action in Cangjie", 8848.88f64) {
            input1, input2, input3, input4, input5 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
            @Assert(9527, input3)
            @Assert("Action in Cangjie", input4)
            @Assert(8848.88f64, input5)
            @Assert(8848.880000, input5)
        }
    }
}
