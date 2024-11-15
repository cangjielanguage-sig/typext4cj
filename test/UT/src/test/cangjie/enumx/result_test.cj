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

// result_test

// ----------------------------------------------------------------

package typext4cj_ut.enumx

import std.unittest.testmacro.*

// ----------------------------------------------------------------

/**
 * ResultTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/09
 */
@Test
public class ResultTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testOk() {
        let valueRvt: Result<Int64, NoneValueException> = Ok(10086)

        @Assert(valueRvt.isOk())
        @Assert(10086, valueRvt.unwarp())
    }

    @TestCase
    public func testErr() {
        let valueRvt: Result<Int64, AssertException> = Err(AssertException())

        @Assert(valueRvt.isErr())
        @AssertThrows[AssertException](valueRvt.unwarp())
    }

    @TestCase
    public func testUnwarp() {
        let valueRvt: Result<Int64, NoneValueException> = Ok(10086)

        @Assert(valueRvt.isOk())
        @Assert(10086, valueRvt.unwarp())
    }

    @TestCase
    public func testUnwarpOr() {
        let valueRvt: Result<Int64, AssertException> = Err(AssertException())

        @Assert(10086, valueRvt.unwarpOr() {
            input=>
            @AssertThrows[AssertException](throw input)
            10086
        })
    }

    @TestCase
    public func testMapOrOk() {
        let valueRvt: Result<Int64, NoneValueException> = Ok(10086)

        let x = valueRvt.mapOr() {
            input => input + 10000
        }

        @Assert(x.isOk())
        @Assert(20086,x.unwarp())
    }

    @TestCase
    public func testMapOrErr() {
        let valueRvt: Result<Int64, AssertException> = Err(AssertException())

        let x = valueRvt.mapOr() {
            input => input + 10000
        }

        @Assert(x.isErr())
    }
}
