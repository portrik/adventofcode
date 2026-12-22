type day = Day00 | Day01 | Day02 | Day03 | Day04 | Day07

val day_from_argument : string -> (day, string) result
val day_to_string : day -> string
val load_day_input : day -> (string, string) result
