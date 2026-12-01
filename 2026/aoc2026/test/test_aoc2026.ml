module Day = Aoc2026.Day

let () =
  match Day.day_from_argument "99" with
  | Error "unknown day 99" -> ()
  | Ok Day.Day00 | Ok Day.Day01 ->
      failwith "Input \"99\": expected an error, got Ok Day00"
  | Error message -> failwith ("Input \"99\": unexpected error: " ^ message)
