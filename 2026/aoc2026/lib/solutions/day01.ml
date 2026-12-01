module CountMap = Map.Make (Int)

let count_occurrence (value : int) (counts : int CountMap.t) : int CountMap.t =
  CountMap.update value
    (function None -> Some 1 | Some n -> Some (n + 1))
    counts

let input_to_sorted_counts (input : string) : (int * int) list =
  let numbers =
    try
      List.map int_of_string
        (List.filter
           (fun line -> Bool.not (String.is_empty line))
           (String.split_all ~sep:"\n" input))
    with Failure _ ->
      prerr_endline
        "Encountered invalid input. One of the lines is not a valid integer";
      exit 1
  in

  let counts = List.fold_right count_occurrence numbers CountMap.empty in
  List.sort
    (fun (_, left_count) (_, right_count) -> Int.compare left_count right_count)
    (CountMap.to_list counts)

let product_of_first_three entries =
  List.take 3 entries
  |> List.fold_left (fun product (key, _) -> product * key) 1

let solve input =
  let sorted_counts = input_to_sorted_counts input in
  let first = product_of_first_three (List.rev sorted_counts) in
  let second = product_of_first_three sorted_counts in

  (string_of_int first, string_of_int second)
