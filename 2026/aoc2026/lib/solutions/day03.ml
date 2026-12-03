let count_squares_from_position (row_without_start : char list)
    (below : char list list) : int =
  let _, squares =
    List.fold_left_map
      (fun position character ->
        match character with
        | '#' ->
            let bottom_left =
              Option.bind (List.nth_opt below position) (fun below_row ->
                  List.nth_opt below_row 0)
            in
            let bottom_right =
              Option.bind (List.nth_opt below position) (fun below_row ->
                  List.nth_opt below_row (position + 1))
            in
            let is_square =
              Option.map
                (fun (left, right) ->
                  if left == '#' && right == '#' then 1 else 0)
                (Option.product bottom_left bottom_right)
            in
            (position + 1, Option.value ~default:0 is_square)
        | _ -> (position + 1, 0))
      0 row_without_start
  in
  List.fold_left ( + ) 0 squares

let rec count_squares_from_row (row : char list) (below : char list list)
    (count : int) : int =
  match row with
  | [] -> count
  | current :: rest when current == '#' ->
      count_squares_from_row rest
        (List.map (fun row -> List.drop 1 row) below)
        count
      + count_squares_from_position rest below
  | _current :: rest ->
      count_squares_from_row rest
        (List.map (fun row -> List.drop 1 row) below)
        count

let rec count_squares (map : char list list) (count : int) : int =
  match map with
  | [] -> count
  | row :: rest ->
      let squares = count_squares_from_row row rest 0 in

      count_squares rest count + squares

let solve_first (map : char list list) : int = count_squares map 0
let solve_second (map : char list list) : int = 0

let solve (input : string) : string * string =
  let map =
    List.map String_functions.explode (String.split_on_char '\n' input)
  in
  let first = solve_first map in
  let second = solve_second map in

  (string_of_int first, string_of_int second)
