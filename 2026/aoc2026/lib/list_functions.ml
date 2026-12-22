let rec replace_implementation (list : 'item list) (item : 'item)
    (position : int) (result : 'item list) : 'item list =
  match list with
  | [] -> result
  | current :: rest when List.length result == position ->
      replace_implementation rest item position (List.append result [ item ])
  | current :: rest ->
      replace_implementation rest item position (List.append result [ current ])

let replace (list : 'item list) (item : 'item) (position : int) : 'item list =
  replace_implementation list item position []
