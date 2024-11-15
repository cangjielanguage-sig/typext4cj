<div align="center">
<h1>typext4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.54.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-0.0%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" />
</p>

## <img alt="" src="./doc/readme-image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

[typext4cj](https://gitcode.com/Cangjie-SIG/typext4cj.git) 是一个不依赖于任何第三方的纯语言类型扩展库。

### 1.1 项目特性

基于语义化的 `Lambda` 命名函数和命名元组以及枚举等类型扩展,提升代码的可读性和可维护性。

### 1.2 项目计划

- `Function` 命名函数
  - `Function`
  - `BiFunction`
  - …
- `Consumer` 命名函数
  - `Consumer`
  - `BiConsumer`
  - …
- `Supplier` 命名函数
  - `Supplier`
  - …
- `Tuple`
  - `StringTuple`
  - `TripleTuple`
  - `Int32Tuple`
  - …
- `Option<T>`
  - `unwrap`
  - `unwrapOr`
  - `tryMap`
    - `map` 命名 `SDK` 不支持了()
  - `mapOr`
- `Result<T,E>`
  - `Ok(T)`
  - `Err(E)`
- `StringBuilder`
  - `chainAppend`
    - 支持链式 `append`

## <img alt="" src="./doc/readme-image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── README.md
├── LICENSE
├── CHANGELOG
├── cjpm.toml
├── codequality
    └── HEADER
├── doc
    └── readme-image
    └── feature_api.md
|
└── src
    └── main
        └── cangjie
            └── enumx
                ├── import.cj
                ├── option.cj
                ├── ressult.cj
            └── lambdax
                ├── lambda.cj
            └── stringx
                ├── import.cj
                ├── string_builder.cj
            └── tuplex
                ├── tuple.cj
            ├── import.cj
            ├── lib.cj
            ├── package.cj
|
└── test
└── HLT
└── LLT
└── UT
    └── src
        └── test
            └── cangjie
                └── enumx
                    ├── import.cj
                    ├── option_test.cj
                    ├── result_test.cj
                └── lambdax
                    ├── import.cj
                    ├── string_builder_test.cj
                └── stringx
                    ├── import.cj
                    ├── lambda_test.cj
                └── tuplex
                    ├── import.cj
                    ├── tuple_test.cj
                ├── import.cj
                ├── lib.cj
                ├── package.cj
```

### 2.2 接口说明

- `Function`
  - `Function<T, R> = (T) -> R`
  - `BiFunction<T, U, R> = (T, U) -> R`
  - ...
- `Consumer`
  - `Consumer<T> = (T) -> Unit`
  - `BiConsumer<T, U> = (T, U) -> Unit`
  - …
- `Supplier`
  - `Supplier<T> = () -> T`
- `Tuple`
  - `Tuple<T, R> = (T, R)`
  - `StringTuple = Tuple<String, String>`
  - `Int64Tuple = Tuple<Int64, Int64>`
  - …
- `Option<T>`
  - `unwrap`
  - `unwrapOr`
  - `map`
  - `mapOr`
- `Result<T,E>`
  - 受 `Rust` `Result` 枚举启发
- `StringBuilder`
  - `chainAppend`

## <img alt="" src="./doc/readme-image/readme-icon-compile.png" style="display: inline-block;" width=3%/> 3 使用说明

### 3.1 编译构建（Win/Linux/Mac）

无需构建,直接引入依赖即可使用。

### 3.2 功能示例

详见 [feature_api](./doc/feature_api.md)

### 3.2 功能示例

```cj
// QuadraFunction
func funcQuadraFunction(
    input1: Int64, 
    input2: String, 
    input3: Int64, 
    input4: String,
    fx: QuadraFunction<Int64, String, Int64, String, String>): String {
    fx(input1, input2, input3, input4)
}

// QuadraConsumer
func funcQuadraConsumer(
    input1: Int64, 
    input2: String, 
    input3: Int64, 
    input4: String,
    fx: QuadraConsumer<Int64, String, Int64, String>): Unit {
    fx(input1, input2, input3, input4)
}
```

### 3.3.如何源码测试 | 调试

#### 3.3.1.下载代码

```shell
# 1.HTTPS
$ git clone https://gitcode.com/Cangjie-SIG/typext4cj.git
# 2.SSH
$ git clone git@gitcode.com:Cangjie-SIG/typext4cj.git
```

#### 3.3.2.编辑器打开 | 命令行工具

```shell
# 1.进入项目根目录
$ cd typext4cj
$ pwd
-> /your/path/typext4cj

# 2.进入单元测试目录
$ cd ./test/UT # 期望未来仓颉项目可以直接在根目录执行 `$ cjpm test`

# 3.执行测试
# 3.1.IDE 直接运行测试用例
# 3.2.
$ cjpm test
->
...
Summary: TOTAL: 39
    PASSED: 39, SKIPPED: 0, ERROR: 0
    FAILED: 0
...
```

## <img alt="" src="./doc/readme-image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 4 参与贡献

本项目由 changjun 实现并维护。技术支持和意见反馈请提Issue。

本项目基于 Apache License 2.0，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目commiter：[@changjun](https://gitcode.com/changjun)
