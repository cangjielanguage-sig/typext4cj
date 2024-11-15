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

// tuple

// ----------------------------------------------------------------

package typext4cj.tuplex

// ----------------------------------------------------------------

public type Tuple<T, R> = (T, R)

public type StringTuple = Tuple<String, String>

// ----------------------------------------------------------------

public type TripleTuple<T, U, R> = (T, U, R)

public type QuadraTuple<T, U, V, R> = (T, U, V, R)

public type PentaTuple<T, U, V, W, R> = (T, U, V, W, R)

// ----------------------------------------------------------------

public type ByteTuple = Tuple<Byte, Byte>

// ----------------------------------------------------------------

public type Int8Tuple = Tuple<Int8, Int8>

public type Int16Tuple = Tuple<Int16, Int16>

public type Int32Tuple = Tuple<Int32, Int32>

public type Int64Tuple = Tuple<Int64, Int64>

// ----------------------------------------------------------------

public type UInt8Tuple = Tuple<UInt8, UInt8>

public type UInt16Tuple = Tuple<UInt16, UInt16>

public type UInt32Tuple = Tuple<UInt32, UInt32>

public type UInt64Tuple = Tuple<UInt64, UInt64>

// ----------------------------------------------------------------

public type IntTuple = Tuple<Int, Int>

public type UIntTuple = Tuple<UInt, UInt>

// ----------------------------------------------------------------
