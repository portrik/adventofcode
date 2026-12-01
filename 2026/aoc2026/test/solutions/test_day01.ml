module Day01 = Aoc2026.Solutions.Day01

let input =
  "57\n\
   57\n\
   55\n\
   57\n\
   76\n\
   78\n\
   57\n\
   45\n\
   43\n\
   78\n\
   43\n\
   76\n\
   43\n\
   78\n\
   57\n\
   45\n\
   57\n\
   76\n\
   43\n\
   43\n\
   76"

let () =
  match Day01.solve input with
  | "186276", "193050" -> ()
  | "186276", second ->
      failwith
        ("Expected the second solution to be 193050, instead got " ^ second)
  | first, _ ->
      failwith ("Expected the first solution to be 186276, instead got " ^ first)
