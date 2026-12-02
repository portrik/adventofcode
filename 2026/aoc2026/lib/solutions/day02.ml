type point = Red | Orange | Yellow | Green | Blue | Violet

let point_distance (point : point) : int =
  match point with
  | Red -> 1
  | Orange -> 2
  | Yellow -> 3
  | Green -> 4
  | Blue -> 5
  | Violet -> 6

module Ipoint = struct
  type t = point

  let compare left right =
    Int.compare (point_distance left) (point_distance right)
end

module PointMap = Map.Make (Ipoint)

let point_from_char (character : char) : point =
  match character with
  | 'r' -> Red
  | 'o' -> Orange
  | 'y' -> Yellow
  | 'g' -> Green
  | 'b' -> Blue
  | 'v' -> Violet
  | unknown ->
      prerr_endline ("Encountered unknown character " ^ Char.escaped unknown);
      exit 1

let distance_between_points (first : point) (second : point) : int =
  let difference = point_distance second - point_distance first in
  match difference with
  | difference when difference > 0 -> difference
  | 0 -> 6
  | negative -> 6 + negative

let rec move_robot (instructions : point list) (current : point)
    (distance : int) : int =
  match instructions with
  | [] -> distance
  | next :: rest ->
      move_robot rest next (distance + distance_between_points current next)

let solve_first (instructions : point list) : int =
  move_robot instructions Red 0

let with_rest list =
  let rec loop prefix pairs = function
    | [] -> List.rev pairs
    | current :: suffix ->
        let rest = List.rev_append prefix suffix in
        loop (current :: prefix) ((current, rest) :: pairs) suffix
  in
  loop [] [] list

let rec find_largest (occurrences : (point * int) list) (previous : point)
    (total : int) : int =
  match occurrences with
  | [] -> total
  | remaining ->
      let total_distances =
        List.map
          (fun ((current, count), rest) ->
            find_largest rest current total
            + distance_between_points previous current
            + ((count - 1) * 6))
          (with_rest remaining)
      in
      List.fold_left max 0 total_distances

let solve_second (instructions : point list) : int =
  let instructions =
    List.fold_left
      (fun counts value ->
        PointMap.update value
          (function None -> Some 1 | Some n -> Some (n + 1))
          counts)
      PointMap.empty instructions
  in
  let occurrences = PointMap.to_list instructions in
  find_largest occurrences Red 0

let solve (input : string) : string * string =
  let instructions = String_functions.explode input in
  let instructions =
    List.map point_from_char
      (List.filter (fun value -> value != '\n') instructions)
  in
  let first = solve_first instructions in
  let second = solve_second instructions in

  (string_of_int first, string_of_int second)
