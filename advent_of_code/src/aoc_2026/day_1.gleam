import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub fn pt_1(input: String) {
  input
  |> string.split("\n")
  |> list.map(int.parse)
  |> result.values
  |> list.group(fn(i) { i })
  |> dict.map_values(fn(_, values) { list.length(values) })
  |> dict.to_list
  |> list.sort(by: fn(x, y) { int.compare(y.1, x.1)})
  |> list.take(3)
  |> list.map(fn(i) {i.0})
  |> list.fold(1, int.multiply)
}

pub fn pt_2(input: String) {
  input
  |> string.split("\n")
  |> list.map(int.parse)
  |> result.values
  |> list.group(fn(i) { i })
  |> dict.map_values(fn(_, values) { list.length(values) })
  |> dict.to_list
  |> list.sort(by: fn(x, y) { int.compare(x.1, y.1)})
  |> list.take(3)
  |> list.map(fn(i) { i.0 })
  |> list.fold(1, int.multiply)
}
