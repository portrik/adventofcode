module Day04 = Aoc2026.Solutions.Day04

let input = "rgbrgbrgbr\n  ?rv\n  o??v???y\n  ??bg?v??\n  ??b?????\n  ???\n"

let () =
  match Day04.solve input with
  | "16", "0" -> ()
  | first, _ when first != "16" ->
      failwith
        ("Expected the first solution to be '15', instead received " ^ first)
  | _, second ->
      failwith
        ("Expected the second solution to be '0', instead received " ^ second)
