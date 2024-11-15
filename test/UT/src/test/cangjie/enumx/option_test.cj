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

// option_test

// ----------------------------------------------------------------

package typext4cj_ut.enumx

import std.unittest.testmacro.*

// ----------------------------------------------------------------

/**
 * OptionTest class.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/09
 */
@Test
public class OptionTest {

    // ----------------------------------------------------------------

    @TestCase
    public func testOptionUnwrap() {
        let x = Some(10086)
        let y = Option<Int64>.None

        @Assert(10086, x.unwrap())
        @AssertThrows[NoneValueException](y.unwrap())
    }

    @TestCase
    public func testOptionUnwrapOr() {
        let x = Some(10086)
        let y = Option<Int64>.None

        @Assert(10086, x.unwrapOr(9527))
        @Assert(9527, y.unwrapOr(9527))
    }

    @TestCase
    public func testOptionMap() {
        let x = Some(10086)
        let x1 = Option<Int64>.None

        let y1 = x.tryMap() {
            input => input + 10000
        }
        let y2 = x1.tryMap() {
            input => input + 10000
        }

        @Assert(20086, y1.unwrap())
        @AssertThrows[NoneValueException](y2.unwrap())
    }

    @TestCase
    public func testOptionMapOr() {
        let x = Some(10086)
        let x1 = Option<Int64>.None

        let y1 = x.mapOr(9527) {
            input => input + 10000
        }

        let y2 = x1.mapOr(9527) {
            input => input + 10000
        }

        @Assert(20086, y1.unwrap())
        @Assert(9527, y2.unwrap())
    }
}
