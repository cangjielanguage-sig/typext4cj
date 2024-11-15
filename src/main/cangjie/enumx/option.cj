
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

// option

// ----------------------------------------------------------------

package typext4cj.enumx

// ----------------------------------------------------------------

public interface OptionExt<T> {
    func unwrap(): T
    func unwrapOr(defaultValue: T): Option<T>
}

public interface OptionMapExt {}

// ----------------------------------------------------------------

public type OptionFunction<T, U> = (T) -> U

// ----------------------------------------------------------------

extend<T> Option<T> <: OptionExt<T> & OptionMapExt {

    // ----------------------------------------------------------------

    public func unwrap(): T {
        match (this) {
            case Some(v) => v
            case None => throw NoneValueException()
        }
    }

    public func unwrapOr(defaultValue: T): Option<T> {
        match (this) {
            case Some(v) => Some(v)
            case None => Some(defaultValue)
        }
    }

    // ----------------------------------------------------------------

    /**
     * <pre>
     * // Cangjie Compiler: 0.54.3 (cjnative)
     * // PASS
     * func map<U>(fx: OptionFunction<T, U>): Option<U>
     * </pre>
     *
     * <pre>
     * // Cangjie Compiler: 0.55.3 (cjnative)
     * // 'map' is not allowed to shadow members of 'Enum-Option<Generics-T>'
     * func map<U>(fx: OptionFunction<T, U>): Option<U>
     * </pre>
     */
    public func tryMap<U>(fx: OptionFunction<T, U>): Option<U> {
        match (this) {
            case Some(v) => Some(fx(v))
            case None => Option<U>.None
        }
    }

    public func mapOr<U>(defaultValue: U, fx: OptionFunction<T, U>): Option<U> {
        match (this) {
            case Some(v) => Some(fx(v))
            case None => Some(defaultValue)
        }
    }
}
