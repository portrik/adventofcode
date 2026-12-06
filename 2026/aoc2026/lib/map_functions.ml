let at (map : 'map_content list list) (row : int) (column : int) :
    'map_content option =
  match (row, column) with
  | row, column when row < 0 || column < 0 -> None
  | row, column ->
      Option.bind (List.nth_opt map row) (fun row -> List.nth_opt row column)
