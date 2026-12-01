import gleam/dict
import gleam/result
import gleam/list
import gleam/int
import gleam/string

pub fn pt_1(input: String) {
  input
  |> string.split("\n")
  |> list.map(int.parse)
  |> result.values
  |> list.group(fn(i){ i })
  |> dict.map_values(fn(_, values) { list.length(values) })
  |> dict.to_list
  |> list.sort(by: fn(x, y) {
    let #(_, a) = x
    let #(_, b) = y

    int.compare(b, a)
  })
  |> list.take(3)
  |> list.map(fn(i){
    let #(x, _) = i
    x
  })
  |> list.fold(1, int.multiply)
}

pub fn pt_2(input: String) {
  input
    |> string.split("\n")
    |> list.map(int.parse)
    |> result.values
    |> list.group(fn(i){ i })
    |> dict.map_values(fn(_, values) { list.length(values) })
    |> dict.to_list
    |> list.sort(by: fn(x, y) {
      let #(_, a) = x
      let #(_, b) = y

      int.compare(a, b)
    })
    |> list.take(3)
    |> list.map(fn(i){
      let #(x, _) = i
      x
    })
    |> list.fold(1, int.multiply)
}
