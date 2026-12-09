# MoonBit 快速上手教程

MoonBit 是一门带类型推断的现代静态类型语言（由 OCaml 核心团队背景的成员创立），主打**小体积 WASM、快编译、全平台工具链**：同一份代码可以编译到 `wasm`、`wasm-gc`、`js`、`native` 四个目标。本教程的所有示例都已在本机工具链上逐个编译运行验证过，跟着敲即可。

> 状态提示：MoonBit 目前仍处于 beta 预览，语言细节在演进。本教程以当前工具链（`moon 0.1.` 系列）为准，与官方文档冲突时请以编译器和官方文档为准。

**你将学到**：建项目与运行 → 变量/函数/字符串 → 控制流 → 枚举与模式匹配 → struct 与方法 → 集合与高阶函数 → 错误处理 → 包与测试 → 多目标构建。

本仓库就是教程的配套工程，每个章节是一个可独立运行的示例包（`cmd/chXX-*`）：

| 章节 | 内容 | 示例 |
|---|---|---|
| 1 | 第一个程序 | [cmd/ch01-hello/main.mbt](cmd/ch01-hello/main.mbt) |
| 2 | 变量、函数、类型、字符串插值 | [cmd/ch02-basics/main.mbt](cmd/ch02-basics/main.mbt) |
| 3 | if / for / while / match | [cmd/ch03-control/main.mbt](cmd/ch03-control/main.mbt) |
| 4 | 枚举、Option、Result | [cmd/ch04-enum/main.mbt](cmd/ch04-enum/main.mbt) |
| 5 | struct 与方法 | [cmd/ch05-struct/main.mbt](cmd/ch05-struct/main.mbt) |
| 6 | 数组、高阶函数 | [cmd/ch06-collections/main.mbt](cmd/ch06-collections/main.mbt) |
| 7 | 错误处理：raise / try-catch | [cmd/ch07-error/main.mbt](cmd/ch07-error/main.mbt) |
| 8 | 包、模块与测试 | [cmd/ch08-module/main.mbt](cmd/ch08-module/main.mbt)、[lib/calc](lib/calc/calc.mbt) |

---

## 0. 环境准备

依赖一个可用的 `git`（`moon` 用它识别仓库）。安装工具链：

```bash
# Linux & macOS
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
```

安装脚本会把 `moon` 装到 `~/.moon/bin` 并往 shell 配置里加 PATH。开一个新终端验证：

```bash
moon version
# moon 0.1.20261207 (454d7df 2026-12-07)   ← 本教程验证时的版本
```

也可以用 VS Code 的 MoonBit 扩展（自带工具链），或在浏览器打开 [Web IDE](https://try.moonbitlang.com/) 零安装体验。

## 1. 建项目并运行

```bash
moon new hello
cd hello
moon run cmd/main
```

`moon new` 生成的工程（以当前工具链为准）：

```
hello/
├── moon.mod              # 模块定义：名字、版本、依赖（相当于一个"仓库级"清单）
├── moon.pkg              # 根目录的包清单
├── hello.mbt             # 根包的库代码
├── hello_test.mbt        # 黑盒测试（只用公开 API）
├── hello_wbtest.mbt      # 白盒测试（可看内部实现）
└── cmd/main/
    ├── moon.pkg          # 声明 pkgtype(kind: "executable")
    └── main.mbt          # 入口 fn main
```

概念上分两层：

- **模块（module）**：由 `moon.mod` 定义，名字形如 `用户名/项目名`，对应 mooncakes 包注册表里的一个发布单元，可以有依赖。
- **包（package）**：目录维度，每个放了 `moon.pkg` 的目录就是一个包；可执行程序必须声明 `pkgtype(kind: "executable")`。

`fn main` 就是程序入口，`println` 是标准库提供的打印函数。跑通后你应该看到 `Hello`。

> 本教程仓库就是按同样结构组织的：每章是 `cmd/` 下的一个 executable 包，所以可以直接 `moon run cmd/ch02-basics` 这样逐章运行。

## 2. 变量、函数与字符串

看 [ch02](cmd/ch02-basics/main.mbt)。MoonBit 的几个基本约定：

- `let` **默认不可变**，要重新赋值必须写 `let mut`。
- 类型可以省略，编译器推断；也可以显式标注 `let pi : Double = 3.14159`。
- **函数体是表达式**，最后一个表达式的值就是返回值，不写 `return`，也不用分号。
- `if` 也是表达式（见第 3 章），整门语言没有"语句/表达式"的割裂。

```moonbit
fn add(a : Int, b : Int) -> Int {
  a + b
}
```

打印与字符串插值注意一个关键细节：**插值语法是 `\{表达式}`（反斜杠 + 花括号），不是 `${}`**——`${}` 只会被当成普通字符原样输出。插值表达式里不能换行，也不能包含 `{}` 和 `"`。

```moonbit
fn greet(name : String) -> String {
  "Hello, \{name}!"
}
```

数字转字符串用 `to_string()` 后拼接，或直接放进插值。运行 ch02 的输出：

```
answer = 42
counter = 1
pi = 3.14159
Hello, MoonBit!
add(20, 22) = 42
pair = (1, one)
next = 43
```

## 3. 控制流

看 [ch03](cmd/ch03-control/main.mbt)。

**if 是表达式**，条件分支汇聚一个共同类型的值：

```moonbit
fn sign(n : Int) -> String {
  if n < 0 {
    "negative"
  } else if n == 0 {
    "zero"
  } else {
    "positive"
  }
}
```

**循环**有三种形态：

```moonbit
for i in 0..<5 { ... }     // 区间，不含右端：0,1,2,3,4
for i in 0..<=5 { ... }    // 含右端
for i in 5>=..1 { ... }    // 倒序，含左端、排除右端：5,4,3,2
for x in array { ... }     // 遍历任意可迭代结构（Array、Map、区间……）

let mut j = 0
while j < 3 { j += 1 }
```

**match 模式匹配**可以带守卫（pattern 后跟 `if` 条件）：

```moonbit
match n {
  0 => println("zero")
  x if x < 0 => println("negative: \{x}")
  _ => println("positive")
}
```

## 4. 枚举、Option 与 Result

这是 MoonBit 最有辨识度的部分。看 [ch04](cmd/ch04-enum/main.mbt)。

`enum` 定义代数数据类型，每个构造子可以携带不同数据；对它 `match` 时**编译器强制穷尽**，漏一个构造子直接报错——这让你在新增一种情况时被迫改完所有处理点：

```moonbit
enum Shape {
  Circle(Double)
  Rect(Double, Double)
  Dot
}

fn area(shape : Shape) -> Double {
  match shape {
    Circle(r) => 3.14159265 * r * r
    Rect(w, h) => w * h
    Dot => 0.0
  }
}
```

两个内置枚举消灭了两个常见痛点：

- `Option[T]` = `Some(值)` | `None`：表示"可能没有"，取代 null。取默认值用 `maybe.unwrap_or(0)`。
- `Result[T, E]` = `Ok(值)` | `Err(错误)`：表示"成功或失败"的**值级**错误（不抛异常），适合边界收敛（第 7 章还有异常级的 `raise`）。

输出节选：

```
circle = 12.5663706
rect = 12
got 42
empty.unwrap_or(0) = 0
ok: 7
```

## 5. struct 与方法

看 [ch05](cmd/ch05-struct/main.mbt)。

构造用类型前缀字面量，或字段简写（变量名与字段同名时省略）：

```moonbit
struct Point {
  x : Int
  y : Int
}

let origin = Point::{ x: 0, y: 0 }
let p = Point::{ x, y }        // 简写：x、y 是同名局部变量
```

方法和关联函数用一条一条的 `fn Type::名字` 声明（**注意：没有 impl 块**，这是和 Rust 最大的语法差异）：

```moonbit
fn Point::new(x : Int, y : Int) -> Point {
  Point::{ x, y }
}

fn Point::manhattan(self : Point) -> Int {
  self.x.abs() + self.y.abs()
}

p.manhattan()   // 点语法调用，self 自动传入
```

第一个参数带 `self : Type` 的就是方法；`Point::new` 这种不带 self 的常作构造子。字段标记 `mut` 后才能重新赋值。

## 6. 数组与高阶函数

看 [ch06](cmd/ch06-collections/main.mbt)。

`Array[T]` 是主力集合：字面量 `[1, 2, 3]`、下标 `xs[0]`、长度 `xs.length()`、追加 `xs.push(v)`（Array 本身即可变，绑定不必加 `mut`）。三个高阶函数收匿名函数 `fn(x) { ... }`：

```moonbit
let doubled = nums.map(fn(x) { x * 2 })
let evens = nums.filter(fn(x) { x % 2 == 0 })
let total = nums.fold(fn(acc, x) { acc + x }, init=0)   // init 是标签参数
```

`for x in nums` 直接遍历，`break/continue` 齐全。

一个小提醒：当前工具链里直接 `println` 集合会触发"用 Debug 代替 Show"的弃用警告，测试里请用 `debug_inspect`（第 8 章），日常打印可以像教程这样手动拼成字符串。

## 7. 错误处理

MoonBit 有两套并存的错误模型，看 [ch07](cmd/ch07-error/main.mbt) 的四种写法：

**A. 值级：Result**（第 4 章）—— 适合库边界、逐个可恢复的失败。

**B. 效果级：raise** —— 函数签名里声明可能抛错，`raise` 中断执行，调用方用 `try ... catch ... noraise` 处理：

```moonbit
fn div(x : Int, y : Int) -> Int raise {
  if y == 0 {
    fail("division by zero")     // 内置的 Failure 构造子
  }
  x / y
}

try div(42, 0) catch {
  e => println("caught: \{e}")
} noraise {
  v => println("ok: \{v}")      // 没抛错走这里
}
```

想要类型化的错误就声明 `suberror`，并在签名标注 `raise DivError`，catch 时按构造子匹配：

```moonbit
suberror DivError {
  DivError(String)
}

fn div_typed(x : Int, y : Int) -> Int raise DivError {
  if y == 0 {
    raise DivError("division by zero")
  }
  x / y
}
```

如果想把抛错表达式收敛成一个 `Result` 值，把表达式包进 `Ok(...)` 再用表达式级 `catch`：

```moonbit
let res : Result[Int, DivError] = Ok(div_typed(10, 3)) catch {
  error => Err(error)
}
```

## 8. 包、模块与测试

看 [ch08](cmd/ch08-module/main.mbt) 和库 [lib/calc](lib/calc/calc.mbt)。

- 库函数标 `pub` 才对外可见。
- 在包的 `moon.pkg` 里用 `import { "模块路径/包路径" @别名 }` 引入，调用写 `@别名.函数名`：

```moonbit
// moon.pkg
import {
  "tutorial/moonbit-quickstart/lib/calc" @calc,
}

// main.mbt
println("\{@calc.add(2, 3)}")
```

- 测试就写在同目录的 `*_test.mbt` 文件里，用 `test "名字" { ... }` 块和标准库的 `assert_eq`：

```moonbit
test "add" {
  assert_eq(@calc.add(1, 2), 3)
}
```

在工程根目录执行：

```bash
moon test
# Total tests: 2, passed: 2, failed: 0.
```

`*_test.mbt` 是黑盒测试（只能用公开 API），`*_wbtest.mbt` 是白盒测试（同包可见内部符号）。快照测试用 `debug_inspect(值， content="期望输出")`，`moon test --update` 会自动回填期望值。

## 9. 构建到各平台

```bash
moon build                                # 按 moon.mod 的 preferred_target（未设置时默认 wasm）
moon build --target wasm cmd/ch01-hello   # WebAssembly
moon build --target js   cmd/ch01-hello   # JavaScript
moon build --target native cmd/ch01-hello # 原生可执行文件
moon run cmd/ch01-hello                   # 直接运行（wasm 经 moonrun 执行）
moon fmt                                  # 格式化源码
moon check                                # 只做类型检查不产文件
```

实测产物（Debug 构建）：

| 目标 | 产物 | 大小 | 运行方式 |
|---|---|---|---|
| wasm | `_build/wasm/debug/build/cmd/ch01-hello/ch01-hello.wasm` | 4.8 KB | `moon run cmd/ch01-hello` 或任意 wasm 运行时 |
| js | `_build/js/debug/build/cmd/ch01-hello/ch01-hello.js` | 入口 271 B | `node ch01-hello.js` |
| native | `_build/native/debug/build/cmd/ch01-hello/ch01-hello.exe` | — | 直接执行 |

能用这么小的体积做到全平台，是 MoonBit "端到端工具链" 定位的直接结果：编译器、构建系统（moon）、包管理器（mooncakes）、测试运行器是一套的。

## 10. 命令速查

| 命令 | 干什么 |
|---|---|
| `moon new <name>` | 新建模块 |
| `moon build [--target X]` | 构建（默认目标或指定 wasm/js/native） |
| `moon run <pkg>` | 运行可执行包的 main |
| `moon test [--update]` | 跑测试（`--update` 回填快照期望） |
| `moon fmt` | 格式化 |
| `moon check` | 只检查不构建 |
| `moon explain <topic>` | 查编译诊断与语言主题的解释 |
| `moon add <user>/<mod>` | 添加 mooncakes 依赖 |
| `moon doc` | 生成文档 / 查符号文档 |

## 11. 常见坑清单

1. **字符串插值是 `\{}` 不是 `${}`**：写 `${x}` 会原样输出，直到你发现输出里有一串字面量才反应过来。
2. **没有 impl 块**：方法是 `fn Type::name(self : Type)` 单条声明，函数名里的 `::` 是给类型命名空间用的（`Point::new`），包访问则是 `@别名.函数`，别混。
3. **默认不可变**：`let` 不可重新赋值，要改写 `let mut`；但数组 `push`/索引赋值不要求绑定可变。
4. **`fold` 的初始值是标签参数**：`xs.fold(f, init=0)`，不能写成双位置参数。
5. **`catch` 转 Result 要包 `Ok(...)`**：`Ok(expr) catch { e => Err(e) }`，裸表达式不行。
6. **默认目标可能出乎意料**：`moon build` 的目标由 `moon.mod` 的 `preferred_target` 决定（模板默认 wasm），跑不起来先看产物路径是不是 `.wasm`。
7. **直接打印集合会警告**：用 `debug_inspect` 或手动拼接，不要依赖 `println(集合）` 的旧 Show 行为。

## 12. 练手与进阶

小练习（写在本工程的 `cmd/` 下试，答案思路在括号里）：

1. 写 `fizzbuzz(n)`：1..=15 中能被 3 整除输出 `Fizz`、被 5 整除输出 `Buzz`、都满足输出 `FizzBuzz`，其余输出数字。（match + 守卫，或 if 表达式）
2. 给 ch04 的 `Shape` 增加 `Triangle(Double, Double)` 构造子，编译器会指出所有要改的 match。（穷尽性）
3. 给 [lib/calc](lib/calc/calc.mbt) 的 `clamp` 补上边界测试并跑 `moon test`。（测试块 + assert_eq）

继续深入读官方资料：

- 📖 文档站：<https://docs.moonbitlang.com>（语言、教程、工具链手册）
- 🎮 交互式 Tour：<https://tour.moonbitlang.com>
- 🌐 浏览器 Web IDE：<https://try.moonbitlang.com>
- 📦 包注册表：<https://mooncakes.io>（`moon add moonbitlang/x` 这样添加依赖）
- 📘 系统教材：<https://moonbitlang.github.io/moonbit-textbook/>

祝编码愉快 —— 从 `moon run cmd/ch01-hello` 开始，逐章跑一遍，大概半小时就能对这门语言建立起完整的体感。🐰
