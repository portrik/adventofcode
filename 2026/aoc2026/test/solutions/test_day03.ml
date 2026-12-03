module Day03 = Aoc2026.Solutions.Day03

let input = "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#"

let rotated_input =
  "....#..\n.......\n#......\n.......\n......#\n.......\n..#....\n"

let () =
  (match Day03.solve input with
  | "2", "0" -> ()
  | "2", second ->
      failwith ("Expected the second solution to be 0, instead got " ^ second)
  | first, _ ->
      failwith ("Expected the first solution to be 2, instead got " ^ first));

  match Day03.solve rotated_input with
  | "0", "1" -> ()
  | "0", second ->
      failwith ("Expected the second solution to be 1, instead got " ^ second)
  | first, _ ->
      failwith ("Expected the first solution to be 0, instead got " ^ first)
