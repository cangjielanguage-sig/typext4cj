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

// lambda

// ----------------------------------------------------------------

package typext4cj.lambdax

// ----------------------------------------------------------------

public type Function<T, R> = (T) -> R

public type Supplier<T> = () -> T

public type Consumer<T> = (T) -> Unit

// ----------------------------------------------------------------

public type BiFunction<T, U, R> = (T, U) -> R

public type DoubleFunction<T, U, R> = BiFunction<T, U, R>

public type TripleFunction<T, U, V, R> = (T, U, V) -> R

public type QuadraFunction<T, U, V, W, R> = (T, U, V, W) -> R

public type PentaFunction<T, U, V, W, Z, R> = (T, U, V, W, Z) -> R

// ----------------------------------------------------------------

public type BiConsumer<T, U> = (T, U) -> Unit

public type DoubleConsumer<T, U> = BiConsumer<T, U>

public type TripleConsumer<T, U, V> = (T, U, V) -> Unit

public type QuadraConsumer<T, U, V, W> = (T, U, V, W) -> Unit

public type PentaConsumer<T, U, V, W, Z> = (T, U, V, W, Z) -> Unit
