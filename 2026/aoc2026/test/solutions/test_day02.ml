module Day02 = Aoc2026.Solutions.Day02

let input = "rybryb"

let () =
  match Day02.solve input with
  | "16", "32" -> ()
  | "16", second ->
      failwith ("Expected the second solution to be 32, instead got " ^ second)
  | first, _ ->
      failwith ("Expected the first solution to be 16, instead got " ^ first)
