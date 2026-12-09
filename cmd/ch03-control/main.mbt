///|
/// `if` 是表达式：每个分支的值汇聚成整体结果，不用写 return。
fn sign(n : Int32) -> String {
  if n < 0 {
    "negative"
  } else if n == 0 {
    "zero"
  } else {
    "positive"
  }
}

///|
fn main {
  println(sign(-3))
  println(sign(0))
  println(sign(7))

  // `for .. in` + 区间：`0..<5` 不含右端；`0..<=5` 含右端。
  // 倒序用 `5>=..1`（含左端、排除右端）、`5>..1`（两端都排除）。
  let mut sum = 0
  for i in 0..<5 {
    sum += i
  }
  println("sum(0..<5) = \{sum}")

  for i in 3>=..1 {
    println("countdown \{i}")
  }

  // while 与常见语言一致。
  let mut j = 0
  while j < 3 {
    j += 1
  }
  println("j = \{j}")

  // `match` 模式匹配，`if` 是守卫条件。
  match 0 - 3 {
    0 => println("zero")
    x if x < 0 => println("negative: \{x}")
    _ => println("positive")
  }
}
