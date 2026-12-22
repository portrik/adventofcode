type barcode_value = Red | Orange | Yellow | Green | Blue | Violet | Unknown
type barcode = barcode_value list

let barcode_value_from_character (character : char) : barcode_value =
  match character with
  | 'r' -> Red
  | 'o' -> Orange
  | 'y' -> Yellow
  | 'g' -> Green
  | 'b' -> Blue
  | 'v' -> Violet
  | '?' -> Unknown
  | unexpected ->
      failwith
        ("Encountered an unexpected barcode value \"" ^ Char.escaped unexpected
       ^ "\"")

let barcode_to_string (barcode : barcode) : string =
  List.fold_left
    (fun result value ->
      result
      ^
      match value with
      | Red -> "r"
      | Orange -> "o"
      | Yellow -> "y"
      | Green -> "g"
      | Blue -> "b"
      | Violet -> "v"
      | Unknown -> "?")
    "" barcode

let barcode_value_matches (left : barcode_value) (right : barcode_value) : bool
    =
  match (left, right) with
  | Unknown, _
  | _, Unknown
  | Red, Red
  | Orange, Orange
  | Yellow, Yellow
  | Green, Green
  | Blue, Blue
  | Violet, Violet ->
      true
  | _, _ -> false

let line_to_barcode (line : string) : barcode =
  line |> String.trim |> String_functions.explode
  |> List.map barcode_value_from_character

let input_to_barcodes (input : string) : barcode list =
  input |> String.split_all ~sep:"\n"
  |> List.filter (fun line -> line |> String.is_empty |> Bool.not)
  |> List.map line_to_barcode

let rec match_barcode_pattern (barcode : barcode) (pattern : barcode_value list)
    (position : int) : bool =
  match barcode with
  | [] -> true
  | current :: rest
    when barcode_value_matches current (List.nth pattern position) ->
      let replacement =
        match current with
        | Unknown -> List.nth pattern position
        | other -> other
      in
      let pattern = List_functions.replace pattern replacement position in
      let position = Int.rem (position + 1) (List.length pattern) in
      match_barcode_pattern rest pattern position
  | _ -> false

let rec shortest_pattern (barcode : barcode) (pattern : barcode_value list) :
    int =
  match (List.length barcode, List.length pattern) with
  | barcode_length, pattern_length when match_barcode_pattern barcode pattern 0
    ->
      List.length pattern
  | _ ->
      let next_value = pattern |> List.length |> List.nth barcode in
      shortest_pattern barcode (List.append pattern [ next_value ])

let solve_first (barcodes : barcode list) : int =
  List.fold_left
    (fun total barcode -> total + shortest_pattern barcode [ List.hd barcode ])
    0 barcodes

(* Extremely inefficient, takes ~40 minutes on M4 Pro Mac *)
let solve_second (barcodes : barcode list) : int =
  let barcode = List.concat barcodes in
  shortest_pattern barcode [ List.hd barcode ]

let solve (input : string) : string * string =
  let barcodes = input_to_barcodes input in
  let first = barcodes |> solve_first |> string_of_int in
  let second = barcodes |> solve_second |> string_of_int in

  (first, second)
