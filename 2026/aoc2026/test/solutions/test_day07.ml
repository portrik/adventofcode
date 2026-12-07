module Day07 = Aoc2026.Solutions.Day07

let input =
  "A is at 10606,13707\n\
   B is +17,-161 from A\n\
   C is -91,+60 from D\n\
   E is at 10379,13888\n\
   G is +0,-0 from H\n\
   SHOVEL is between F and C\n\
   F is at 9960,13817\n\
   D is between E and B\n"

let () =
  match Day07.solve input with
  | "10185,13797", "0,0" -> ()
  | first, "0,0" ->
      failwith
        ("Expected the first solution to be '10185,13797', instead received "
       ^ first)
  | _, second ->
      failwith
        ("Expected the second solution to be '0,0', instead received " ^ second)
