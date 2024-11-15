# `Feature API`

## 1.`Function`

### 1.1.`Function`

```cj
func funcFunction(input: Int64, fx: Function<Int64, String>): String {
    fx(input)
}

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
```



#### 1.1.1.`code`

```cj
public type Function<T, R> = (T) -> R
```

#### 1.1.2.`usage`

```cj
    @TestCase
    public func testBiFunction() {
        let funcBiFunctionRvt = funcBiFunction(10086, "Hello") {
            input1, input2 => input2 + ", " + input1.toString()
        }

        @Assert("Hello, 10086", funcBiFunctionRvt)
    }
```



### 1.2.`BiFunction`

#### 1.2.1.`code`

```cj
public type BiFunction<T, U, R> = (T, U) -> R
```

#### 1.2.2.`usage`

```cj
    @TestCase
    public func testBiFunction() {
        let funcBiFunctionRvt = funcBiFunction(10086, "Hello") {
            input1, input2 => input2 + ", " + input1.toString()
        }

        @Assert("Hello, 10086", funcBiFunctionRvt)
    }
```



### 1.3.`DoubleFunction`
#### 1.3.1.`code`

```cj
public type DoubleFunction<T, U, R> = BiFunction<T, U, R>

// @see BiFunction
```

#### 1.3.2.`usage`

```cj
    @TestCase
    public func testDoubleFunction() {
        let funcDoubleFunctionRvt = funcDoubleFunction(10086, "Hello") {
            input1, input2 => input2 + ", " + input1.toString()
        }

        @Assert("Hello, 10086", funcDoubleFunctionRvt)
    }
```

### 1.4.`TripleFunction`
#### 1.4.1.`code`

```cj
public type TripleFunction<T, U, V, R> = (T, U, V) -> R
```

#### 1.4.2.`usage`

```cj
    @TestCase
    public func testTripleFunction() {
        let funcTripleFunctionRvt = funcTripleFunction(10086, "Hello", 9527) {
            input1, input2, input3 => input2 + ", " + input1.toString() + ", " + input3.toString()
        }

        @Assert("Hello, 10086, 9527", funcTripleFunctionRvt)
    }
```

### 1.5.`QuadraFunction`

#### 1.5.1.`code`

```cj
public type QuadraFunction<T, U, V, W, R> = (T, U, V, W) -> R
```

#### 1.5.2.`usage`

```cj
    @TestCase
    public func testQuadraFunction() {
        let funcQuadraFunctionRvt = funcQuadraFunction(10086, "Hello", 9527, "Cangjie") {
            input1, input2, input3, input4 => input2 + ", " + input4 + ", " + input1.toString() + ", " +
                input3.toString()
        }

        @Assert("Hello, Cangjie, 10086, 9527", funcQuadraFunctionRvt)
    }
```

### 1.6.`PentaFunction`

#### 1.6.1.`code`

```cj
public type PentaFunction<T, U, V, W, Z, R> = (T, U, V, W, Z) -> R
```

#### 1.6.2.`usage`

```cj
    @TestCase
    public func testPentaFunction() {
        let funcPentaFunctionRvt = funcPentaFunction(10086, "Hello", 9527, "Cangjie", 8848.88f64) {
            input1, input2, input3, input4, input5 => input2 + ", " + input4 + ", " + input1.toString() + ", " +
                input3.toString() + ", " + input5.toString()
        }

        @Assert("Hello, Cangjie, 10086, 9527, 8848.880000", funcPentaFunctionRvt)
    }
```



## 2.`Consumer`

```cj
func funcConsumer(input: Int64, fx: Consumer<Int64>): Unit {
    fx(input)
}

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
```



### 2.1.`Consumer`

#### 2.1.1.`code`

```cj
public type Consumer<T> = (T) -> Unit
```

#### 2.1.2.`usage`

```cj
    @TestCase
    public func testConsumer() {
        funcConsumer(10086) {
            input => @Assert(10086, input)
        }
    }
```

### 2.2.`BiConsumer`

#### 2.2.1.`code`

```cj
public type BiConsumer<T, U> = (T, U) -> Unit
```

#### 2.2.2.`usage`

```cj
    @TestCase
    public func testBiComsumer() {
        funcBiConsumer(10086, "Hello, Cangjie!") {
            input1, input2 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
        }
    }
```

### 2.3.`DoubleConsumer`

#### 2.3.1.`code`

```cj
public type DoubleConsumer<T, U> = BiConsumer<T, U>
```

#### 2.3.2.`usage`

```cj
    @TestCase
    public func testDoubleConsumer() {
        funcDoubleConsumer(10086, "Hello, Cangjie!") {
            input1, input2 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
        }
    }
```

### 2.4.`TripleConsumer`

#### 2.4.1.`code`

```cj
public type TripleConsumer<T, U, V> = (T, U, V) -> Unit
```

#### 2.4.2.`usage`

```cj
    @TestCase
    public func testTripleConsumer() {
        funcTripleConsumer(10086, "Hello, Cangjie!", 9527) {
            input1, input2, input3 =>
            @Assert(10086, input1)
            @Assert("Hello, Cangjie!", input2)
            @Assert(9527, input3)
        }
    }
```

### 2.5.`QuadraConsumer`

#### 2.5.1.`code`

```cj
public type QuadraConsumer<T, U, V, W> = (T, U, V, W) -> Unit
```

#### 2.5.2.`usage`

```cj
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
```

### 2.6.`PentaConsumer`

#### 2.6.1.`code`

```cj
public type PentaConsumer<T, U, V, W, Z> = (T, U, V, W, Z) -> Unit
```

#### 2.6.2.`usage`

```cj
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
```



## 3.`Supplier`

### 3.1.`Supplier`

```cj
func funcSupplier(fx: Supplier<Int64>): Int64 {
    fx()
}
```



#### 3.1.1.`code`

```cj
public type Supplier<T> = () -> T
```

#### 3.1.2.`usage`

```cj
    @TestCase
    public func testSupplier() {
        let funcSupplierRvt = funcSupplier() {
            10086
        }

        @Assert(10086, funcSupplierRvt)
    }
```



## 4.`Tuple`

### 4.1.`Tuple`

#### 4.1.1.`code`

```cj
public type Tuple<T, R> = (T, R)
```

#### 4.1.2.`usage`

```cj
    @TestCase
    public func testTuple() {
        let (x, y): Tuple<Int64, String> = (9527, "ZHOUxingxing")

        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
    }
```

### 4.2.`StringTuple`

#### 4.2.1.`code`

```cj
public type StringTuple = Tuple<String, String>
```

#### 4.2.2.`usage`

```cj
    @TestCase
    public func testStringTuple() {
        let (x, y): StringTuple = ("9527", "ZHOUxingxing")

        @Assert("9527", x)
        @Assert("ZHOUxingxing", y)
    }
```

### 4.3.`TripleTuple`

#### 4.3.1.`code`

```cj
public type TripleTuple<T, U, R> = (T, U, R)
```

#### 4.3.2.`usage`

```cj
    @TestCase
    public func testTripleTuple() {
        let (x, y, z): TripleTuple<Int64, String, Float64> = (9527, "ZHOUxingxing", 8848.88f64)

        @Assert(9527, x)
        @Assert("ZHOUxingxing", y)
        @Assert(8848.88f64, z)
        @Assert(8848.880000, z)
    }
```

### 4.4.`QuadraTuple`

#### 4.4.1.`code`

```cj
public type QuadraTuple<T, U, V, R> = (T, U, V, R)
```

#### 4.4.2.`usage`

```cj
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
```

### 4.5.`PentaTuple`

#### 4.5.1.`code`

```cj
public type PentaTuple<T, U, V, W, R> = (T, U, V, W, R)
```

#### 4.5.2.`usage`

```cj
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
```

### 4.6.`ByteTuple`

#### 4.6.1.`code`

```cj
public type ByteTuple = Tuple<Byte, Byte>
```

#### 4.6.2.`usage`

```cj

```

### 4.7.`Int8Tuple`

#### 4.7.1.`code`

```cj
public type Int8Tuple = Tuple<Int8, Int8>
```

#### 4.7.2.`usage`

```cj
    @TestCase
    public func testInt8Tuple() {
        let (x, y): Int8Tuple = (13i8, 14i8)

        @Assert(13i8, x)
        @Assert(14i8, y)
    }
```

### 4.8.`Int16Tuple`

#### 4.8.1.`code`

```cj
public type Int16Tuple = Tuple<Int16, Int16>
```

#### 4.8.2.`usage`

```cj
    @TestCase
    public func testInt16Tuple() {
        let (x, y): Int16Tuple = (128i16, 255i16)

        @Assert(128i16, x)
        @Assert(255i16, y)
    }
```

### 4.9.`Int32Tuple`

#### 4.9.1.`code`

```cj
public type Int32Tuple = Tuple<Int32, Int32>
```

#### 4.9.2.`usage`

```cj
    @TestCase
    public func testInt32Tuple() {
        let (x, y): Int32Tuple = (-512i32, 1024i32)

        @Assert(-512i32, x)
        @Assert(1024i32, y)
    }
```

### 4.10.`Int64Tuple`

#### 4.10.1.`code`

```cj
public type Int64Tuple = Tuple<Int64, Int64>
```

#### 4.10.2.`usage`

```cj
    @TestCase
    public func testInt64Tuple() {
        let (x, y): Int64Tuple = (-1723297830482i64, 1723297830482i64)

        @Assert(-1723297830482i64, x)
        @Assert(1723297830482i64, y)
    }
```

### 4.11.`UInt8Tuple`

#### 4.11.1.`code`

```cj
public type UInt8Tuple = Tuple<UInt8, UInt8>
```

#### 4.11.2.`usage`

```cj
    @TestCase
    public func testUInt8Tuple() {
        let (x, y): UInt8Tuple = (13u8, 14u8)

        @Assert(13u8, x)
        @Assert(14u8, y)
    }
```

### 4.12.`UInt16Tuple`

#### 4.12.1.`code`

```cj
public type UInt16Tuple = Tuple<UInt16, UInt16>
```

#### 4.12.2.`usage`

```cj
    @TestCase
    public func testUInt16Tuple() {
        let (x, y): UInt16Tuple = (128u16, 255u16)

        @Assert(128u16, x)
        @Assert(255u16, y)
    }
```

### 4.13.`UInt32Tuple`

#### 4.13.1.`code`

```cj
public type UInt32Tuple = Tuple<UInt32, UInt32>
```

#### 4.13.2.`usage`

```cj
    @TestCase
    public func testUInt32Tuple() {
        let (x, y): UInt32Tuple = (512u32, 1024u32)

        @Assert(512u32, x)
        @Assert(1024u32, y)
    }
```

### 4.14.`UInt64Tuple`

#### 4.14.1.`code`

```cj
public type UInt64Tuple = Tuple<UInt64, UInt64>
```

#### 4.14.2.`usage`

```cj
    @TestCase
    public func testUInt64Tuple() {
        let (x, y): UInt64Tuple = (1723297830482u64, 1723297948501u64)

        @Assert(1723297830482u64, x)
        @Assert(1723297948501u64, y)
    }
```

### 4.15.`IntTuple`

#### 4.15.1.`code`

```cj
public type IntTuple = Tuple<Int, Int>
```

#### 4.15.2.`usage`

```cj
    @TestCase
    public func testIntTuple() {
        let (x, y): IntTuple = (-1723297830482i64, 1723297830482i64)

        @Assert(-1723297830482i64, x)
        @Assert(1723297830482i64, y)
    }
```

### 4.16.`UIntTuple`

#### 4.16.1.`code`

```cj
public type UIntTuple = Tuple<UInt, UInt>
```

#### 4.16.2.`usage`

```cj
    @TestCase
    public func testUIntTuple() {
        let (x, y): UIntTuple = (1723297830482u64, 1723297948501u64)

        @Assert(1723297830482u64, x)
        @Assert(1723297948501u64, y)
    }
```



## 5.`Option<T>`

```cj
public interface OptionExt<T> {
    func unwrap(): T
    func unwrapOr(defaultValue: T): Option<T>
}

public interface OptionMapExt {}


public type OptionFunction<T, U> = (T) -> U
```



### 5.1.`unwrap`

#### 5.1.1.`code`

```cj
public func unwrap(): T {
    match (this) {
        case Some(v) => v
        case None => throw NoneValueException()
    }
}
```

#### 5.1.2.`usage`

```cj
    @TestCase
    public func testOptionUnwrap() {
        let x = Some(10086)
        let y = Option<Int64>.None

        @Assert(10086, x.unwrap())
        @AssertThrows[NoneValueException](y.unwrap())
    }
```

### 5.2.`unwrapOr`

#### 5.2.1.`code`

```cj
public func unwrapOr(defaultValue: T): Option<T> {
    match (this) {
        case Some(v) => Some(v)
        case None => Some(defaultValue)
    }
}
```

#### 5.2.2.`usage`

```cj
    @TestCase
    public func testOptionUnwrapOr() {
        let x = Some(10086)
        let y = Option<Int64>.None

        @Assert(10086, x.unwrapOr(9527))
        @Assert(9527, y.unwrapOr(9527))
    }
```

### 5.3.`tryMap`

> 最开始是本想命名为: `map`, 结果在 `Cangjie Compiler: 0.55.3 (cjnative)` 会错误提示,于是换为了 `tryMap`

#### 5.3.1.`code`

```cj
public func tryMap<U>(fx: OptionFunction<T, U>): Option<U> {
    match (this) {
        case Some(v) => Some(fx(v))
        case None => Option<U>.None
    }
}
```

#### 5.3.2.`usage`

```cj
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
```

### 5.4.`mapOr`

#### 5.4.1.`code`

```cj
public func mapOr<U>(defaultValue: U, fx: OptionFunction<T, U>): Option<U> {
    match (this) {
        case Some(v) => Some(fx(v))
        case None => Some(defaultValue)
    }
}
```

#### 5.4.2.`usage`

```cj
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
```



## 6.`Result<T,E>`

> 考虑到实际使用场景,没有像 `Rust` 一样设计的很复杂,如有使用场景可补充完善。

```cj
public enum Result<T, E> where E <: Exception {

    | Ok(T)
    | Err(E)

}
```



### 6.1.`isOk`

#### 6.1.1.`code`

```cj
public func isOk(): Bool {
    match (this) {
        case Ok(_) => true
        case Err(_) => false
    }
}
```

#### 6.1.2.`usage`

```cj
    @TestCase
    public func testOk() {
        let valueRvt: Result<Int64, NoneValueException> = Ok(10086)

        @Assert(valueRvt.isOk())
        @Assert(10086, valueRvt.unwarp())
    }
```

### 6.2.`isErr`

#### 6.2.1.`code`

```cj
public func isErr(): Bool {
	!isOk()
}
```

#### 6.2.2.`usage`

```cj
    @TestCase
    public func testErr() {
        let valueRvt: Result<Int64, AssertException> = Err(AssertException())

        @Assert(valueRvt.isErr())
        @AssertThrows[AssertException](valueRvt.unwarp())
    }
```

### 6.3.`unwarp`

#### 6.3.1.`code`

```cj
public func unwarp(): T {
    match (this) {
        case Ok(v) => v
        case Err(e) => throw e
    }
}
```

#### 6.3.2.`usage`

```cj
    @TestCase
    public func testUnwarp() {
        let valueRvt: Result<Int64, NoneValueException> = Ok(10086)

        @Assert(valueRvt.isOk())
        @Assert(10086, valueRvt.unwarp())
    }
```

### 6.4.`unwarpOr`

#### 6.4.1.`code`

```cj
public func unwarpOr(fx: ExceptionFunction<E, T>): T {
    match (this) {
        case Ok(v) => v
        case Err(e) => fx(e)
    }
}
```

#### 6.4.2.`usage`

```cj
    @TestCase
    public func testUnwarpOr() {
        let valueRvt: Result<Int64, AssertException> = Err(AssertException())

        @Assert(10086, valueRvt.unwarpOr() {
            input=>
            @AssertThrows[AssertException](throw input)
            10086
        })
    }
```

### 6.5.`mapOr`

#### 6.5.1.`code`

```cj
public func mapOr<U>(fx: ResultFunction<T, U>): Result<U, E> {
    match (this) {
        case Ok(v) => Ok(fx(v))
        case Err(e) => Err(e)
    }
}
```

#### 6.5.2.`usage`

```cj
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
```



## 7.`StringBuilder`

### 7.1.`chainAppend`

#### 7.1.1.`code`

```cj
public interface StringBuilderExt {}

extend StringBuilder <: StringBuilderExt {
    public func chainAppend<T>(str: T): StringBuilder where T <: ToString {
        this.append(str)

        return this
    }
}
```

#### 7.1.2.`usage`

```cj
    @TestCase
    public func testChainAppend() {
        var ctx = StringBuilder()
        ctx.chainAppend("Hello").append(", World")

        @Assert(ctx.toString() == "Hello, World")
    }
```



