///|
/// 把数组拼成一行字符串，方便打印（直接打印集合会触发弃用警告，测试时用 debug_inspect）。
fn show_ints(xs : Array[Int32]) -> String {
  let mut s = "["
  let mut first = true
  for x in xs {
    if !first {
      s = s + ", "
    }
    first = false
    s = s + x.to_string()
  }
  s + "]"
}

///|
fn main {
  let nums = [1, 2, 3, 4, 5]

  // 高阶函数：map/filter 接收匿名函数 fn(参数） { 表达式 }。
  let doubled = nums.map(fn(x) { x * 2 })
  let evens = nums.filter(fn(x) { x % 2 == 0 })

  // fold 把元素累积成一个值；初始值用标签参数 init= 传入。
  let total = nums.fold(fn(acc, x) { acc + x }, init=0)

  println("nums = \{show_ints(nums)}")
  println("doubled = \{show_ints(doubled)}")
  println("evens = \{show_ints(evens)}")
  println("total = \{total}")

  // Array 下标访问与长度。
  println("nums[0] = \{nums[0]}, len = \{nums.length()}")

  // 可变数组：push 直接追加元素（Array 本身可变，绑定不用加 mut）。
  let buf : Array[Int32] = []
  buf.push(10)
  buf.push(20)
  println("buf = \{show_ints(buf)}")

  // for .. in 遍历数组元素（也可带下标，见官方教程）；
  // break/continue 与常见语言相同。
  for x in buf {
    if x > 15 {
      break
    }
    println("visit \{x}")
  }
}
