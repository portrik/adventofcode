type coordinates = { x : int; y : int }

type node =
  | StaticNode of { name : string; coordinates : coordinates }
  | RelativeNode of {
      name : string;
      relative_to : node;
      distance : coordinates;
    }
  | BetweenNode of { name : string; start : node; finish : node }
  | PlaceholderNode of { name : string }

let is_named_node (node : node) (seeked_name : string) : bool =
  match node with
  | StaticNode { name }
  | RelativeNode { name }
  | BetweenNode { name }
  | PlaceholderNode { name } ->
      seeked_name = name

let static_node_pattern =
  Re.Pcre.regexp {|(?<name>[A-Z]+) is at (?<x>\d*),(?<y>\d*)|}

let relative_node_pattern =
  Re.Pcre.regexp
    {|(?<name>[A-Z]+) is (?<x>(\+|-)\d*),(?<y>(\+|-)\d*) from (?<other_name>[A-Z]+)|}

let between_node_pattern =
  Re.Pcre.regexp
    {|(?<name>[A-Z]+) is between (?<start>[A-Z]+) and (?<finish>[A-Z]+)|}

let captures (pattern : Re.re) (line : string) : string -> string option =
  let groups = Re.exec_opt pattern line in
  fun (name : string) ->
    Option.bind groups (fun (groups : Re.Pcre.groups) ->
        Re.Pcre.get_named_substring_opt pattern name groups)

let capture_coordinates capture =
  let x = Option.bind (capture "x") int_of_string_opt in
  let y = Option.bind (capture "y") int_of_string_opt in
  match (x, y) with Some x, Some y -> Some { x; y } | _ -> None

let static_node_from_line (line : string) : node option =
  let capture = captures static_node_pattern line in
  match (capture "name", capture_coordinates capture) with
  | Some name, Some coordinates -> Some (StaticNode { name; coordinates })
  | _ -> None

let relative_node_from_line (line : string) : node option =
  let capture = captures relative_node_pattern line in
  match (capture "name", capture_coordinates capture, capture "other_name") with
  | Some name, Some distance, Some other_name ->
      let relative_to = PlaceholderNode { name = other_name } in
      Some (RelativeNode { name; relative_to; distance })
  | _ -> None

let between_node_from_line (line : string) : node option =
  let capture = captures between_node_pattern line in
  match (capture "name", capture "start", capture "finish") with
  | Some name, Some start_name, Some finish_name ->
      let start = PlaceholderNode { name = start_name } in
      let finish = PlaceholderNode { name = finish_name } in
      Some (BetweenNode { name; start; finish })
  | _ -> None

let node_from_line (line : string) : (node, string) result =
  let parsers =
    [ static_node_from_line; relative_node_from_line; between_node_from_line ]
  in
  match List.find_map (fun parse -> parse line) parsers with
  | Some node -> Ok node
  | None -> Error ("Line \"" ^ line ^ "\" does not match any node type")

let rec get_node_coordinates (node : node) (all_nodes : node list) : coordinates
    =
  match node with
  | StaticNode { coordinates } -> coordinates
  | RelativeNode { relative_to; distance } ->
      let relative_coordinates = get_node_coordinates relative_to all_nodes in
      {
        x = relative_coordinates.x + distance.x;
        y = relative_coordinates.y + distance.y;
      }
  | BetweenNode { start; finish } ->
      let start = get_node_coordinates start all_nodes in
      let finish = get_node_coordinates finish all_nodes in
      {
        x = start.x + ((finish.x - start.x) / 2);
        y = start.y + ((finish.y - start.y) / 2);
      }
  | PlaceholderNode { name } -> (
      match List.find_opt (fun node -> is_named_node node name) all_nodes with
      | Some node -> get_node_coordinates node all_nodes
      | None ->
          prerr_endline
            ("Could not find placeholder node with name \"" ^ name ^ "\"");
          exit 1)

let solve_first (nodes : node list) : coordinates =
  let start_node = List.find (fun node -> is_named_node node "SHOVEL") nodes in
  get_node_coordinates start_node nodes

let solve_second (nodes : node list) : coordinates = { x = 0; y = 0 }

let solve (input : string) : string * string =
  let nodes =
    List.filter_map
      (fun line ->
        match node_from_line line with
        | Ok line -> Some line
        | Error error ->
            prerr_endline error;
            None)
      (String.split_all ~sep:"\n" input)
  in
  let first = solve_first nodes in
  let second = solve_second nodes in

  ( string_of_int first.x ^ "," ^ string_of_int first.y,
    string_of_int second.x ^ "," ^ string_of_int second.y )
