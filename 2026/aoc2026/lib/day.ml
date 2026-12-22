type day = Day00 | Day01 | Day02 | Day03 | Day04 | Day07

let day_from_argument (day : string) : (day, string) result =
  try
    match int_of_string_opt day with
    | Some 0 -> Ok Day00
    | Some 1 -> Ok Day01
    | Some 2 -> Ok Day02
    | Some 3 -> Ok Day03
    | Some 4 -> Ok Day04
    | Some 7 -> Ok Day07
    | Some _ | None -> Error ("unknown day " ^ day)
  with Sys_error message -> Error message

let day_to_string (day : day) : string =
  match day with
  | Day00 -> "00.txt"
  | Day01 -> "01.txt"
  | Day02 -> "02.txt"
  | Day03 -> "03.txt"
  | Day04 -> "04.txt"
  | Day07 -> "07.txt"

let load_day_input (day : day) : (string, string) result =
  let file_name = "../input/" ^ day_to_string day in
  try Ok (In_channel.with_open_text file_name In_channel.input_all)
  with Sys_error message -> Error message
