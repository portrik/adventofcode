module Day04 = Aoc2026.Solutions.Day04

let input =
  "rro??\n\
   ?g\n\
   ?g???\n\
   ??r?????\n\
   ??g?\n\
   ??\n\
   yy?v?o\n\
   ???v\n\
   b?g??\n\
   ?y??v?or\n\
   ????r?o\n\
   ??\n\
   ?????\n\
   ?r??v?r\n"

let () =
  match Day04.solve input with
  | "31", "16" -> ()
  | first, _ when first <> "31" ->
      failwith
        ("Expected the first solution to be '31', instead received " ^ first)
  | _, second ->
      failwith
        ("Expected the second solution to be '16', instead received " ^ second)
