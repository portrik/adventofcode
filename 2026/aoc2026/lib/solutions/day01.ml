module CountMap = Map.Make (Int)

let count_occurrence (value : int) (counts : int CountMap.t) : int CountMap.t =
  CountMap.update value
    (function None -> Some 1 | Some n -> Some (n + 1))
    counts

let solve_first (input : string) : int =
  let numbers =
    List.map int_of_string
      (List.filter
         (fun line -> Bool.not (String.is_empty line))
         (String.split_all ~sep:"\n" input))
  in

  let counts = List.fold_right count_occurrence numbers CountMap.empty in
  let sorted_counts =
    List.sort
      (fun (_, left_count) (_, right_count) ->
        Int.compare left_count right_count)
      (CountMap.to_list counts)
  in
  let top_three = List.take 3 (List.rev sorted_counts) in
  let top_three = List.map (fun (key, _) -> key) top_three in

  List.fold_right ( * ) top_three 1

let solve_second (input : string) : int =
  let numbers =
    List.map int_of_string
      (List.filter
         (fun line -> Bool.not (String.is_empty line))
         (String.split_all ~sep:"\n" input))
  in

  let counts = List.fold_right count_occurrence numbers CountMap.empty in
  let sorted_counts =
    List.sort
      (fun (_, left_count) (_, right_count) ->
        Int.compare left_count right_count)
      (CountMap.to_list counts)
  in
  let top_three = List.take 3 sorted_counts in
  let top_three = List.map (fun (key, _) -> key) top_three in

  List.fold_right ( * ) top_three 1

let solve (input : string) : string * string =
  let first = solve_first input in
  let second = solve_second input in

  (string_of_int first, string_of_int second)
