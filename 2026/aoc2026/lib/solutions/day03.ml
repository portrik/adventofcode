let solve_first (map : char list list) : int =
  let count_squares_from_position (row_without_start : char list)
      (below : char list list) : int =
    let _, squares =
      List.fold_left_map
        (fun position character ->
          match character with
          | '#' ->
              let bottom_left = Map_functions.at below position 0 in
              let bottom_right =
                Map_functions.at below position (position + 1)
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
  in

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
  in

  let rec count_squares (map : char list list) (count : int) : int =
    match map with
    | [] -> count
    | row :: rest ->
        count_squares rest count + count_squares_from_row row rest 0
  in

  count_squares map 0

let solve_second (map : char list list) : int =
  let find_squares_from_top_left map position =
    let rec scan_columns offset length count = function
      | [] -> count
      | cell :: rest ->
          let count =
            match cell with
            | '#'
              when Map_functions.at map length (position - offset) = Some '#'
                   && Map_functions.at map (offset + length)
                        (position + length - offset)
                      = Some '#' ->
                count + 1
            | _ -> count
          in
          scan_columns offset (length + 1) count rest
    in
    let rec scan_rows offset count = function
      | [] -> count
      | row :: rest ->
          let count =
            scan_columns offset 1 count (List.drop (position + 1) row)
          in
          scan_rows (offset + 1) count rest
    in
    scan_rows 0 0 map
  in

  let rec count_shifted_squares_from_row (map : char list list)
      (position_on_row : int) (count : int) : int =
    let current = List.nth_opt (List.nth map 0) position_on_row in
    match current with
    | Some '#' ->
        count_shifted_squares_from_row map (position_on_row + 1)
          (count + find_squares_from_top_left map position_on_row)
    | Some _other ->
        count_shifted_squares_from_row map (position_on_row + 1) count
    | None -> count
  in

  let rec count_shifted_squares (map : char list list) (count : int) : int =
    match map with
    | [] -> count
    | row :: rest ->
        count_shifted_squares rest count
        + count_shifted_squares_from_row map 0 0
  in

  count_shifted_squares map 0

let solve (input : string) : string * string =
  let map =
    List.map String_functions.explode (String.split_on_char '\n' input)
  in
  let first = solve_first map in
  let second = solve_second map in

  (string_of_int first, string_of_int second)
