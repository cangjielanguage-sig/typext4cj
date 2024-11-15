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

// result

// ----------------------------------------------------------------

package typext4cj.enumx

// ----------------------------------------------------------------

public type ExceptionFunction<E, T> = (E) -> T

public type ResultFunction<T, U> = (T) -> U

// ----------------------------------------------------------------

/**
 * {@code Result} Enum.
 *
 * @author changjun
 * @version 0.1.0
 * @since 2024/08/09
 */
public enum Result<T, E> where E <: Exception {

    // ----------------------------------------------------------------

    | Ok(T)
    | Err(E)

    // ----------------------------------------------------------------

    public func isOk(): Bool {
        match (this) {
            case Ok(_) => true
            case Err(_) => false
        }
    }

    public func isErr(): Bool {
        !isOk()
    }

    // ----------------------------------------------------------------

    public func unwarp(): T {
        match (this) {
            case Ok(v) => v
            case Err(e) => throw e
        }
    }

    // ----------------------------------------------------------------

    public func unwarpOr(fx: ExceptionFunction<E, T>): T {
        match (this) {
            case Ok(v) => v
            case Err(e) => fx(e)
        }
    }

    // ----------------------------------------------------------------

    public func mapOr<U>(fx: ResultFunction<T, U>): Result<U, E> {
        match (this) {
            case Ok(v) => Ok(fx(v))
            case Err(e) => Err(e)
        }
    }
}
