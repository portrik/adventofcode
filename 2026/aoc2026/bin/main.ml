module Day = Aoc2026.Day
module Day00 = Aoc2026.Solutions.Day00
module Day01 = Aoc2026.Solutions.Day01
module Day02 = Aoc2026.Solutions.Day02
module Day03 = Aoc2026.Solutions.Day03
module Day04 = Aoc2026.Solutions.Day04
module Day07 = Aoc2026.Solutions.Day07

let ( let* ) = Result.bind

let read_input (argument : string) : (Day.day * string, string) result =
  let* day = Day.day_from_argument argument in
  let* day_input = Day.load_day_input day in
  Ok (day, day_input)

let () =
  if Array.length Sys.argv < 2 then (
    prerr_endline "Usage: aoc2026 DAY";
    exit 2);

  let first, second =
    match read_input Sys.argv.(1) with
    | Ok (day, day_input) -> (
        match day with
        | Day00 -> Day00.solve day_input
        | Day01 -> Day01.solve day_input
        | Day02 -> Day02.solve day_input
        | Day03 -> Day03.solve day_input
        | Day04 -> Day04.solve day_input
        | Day07 -> Day07.solve day_input)
    | Error message ->
        prerr_endline message;
        exit 1
  in
  print_string ("First solution: " ^ first);
  print_newline ();
  print_string ("Second solution: " ^ second);
  print_newline ()
