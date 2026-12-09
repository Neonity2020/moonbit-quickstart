///|
/// 两个整数相加。
pub fn add(a : Int32, b : Int32) -> Int32 {
  a + b
}

///|
/// 把 x 夹到 [lo, hi] 区间内。
pub fn clamp(x : Int32, lo : Int32, hi : Int32) -> Int32 {
  if x < lo {
    lo
  } else if x > hi {
    hi
  } else {
    x
  }
}
