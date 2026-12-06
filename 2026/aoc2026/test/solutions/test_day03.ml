module Day03 = Aoc2026.Solutions.Day03

let inputs_with_counts =
  [
    ("#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#", "2", "4");
    ("....#..\n.......\n#......\n.......\n......#\n.......\n..#....\n", "0", "1");
    ( "#######\n#######\n#######\n#######\n#######\n#######\n#######",
      "91",
      "196" );
    ("#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#", "5", "6");
    ("..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#..", "0", "6");
  ]

let () =
  List.iter
    (fun input_with_count ->
      let input, first, second = input_with_count in

      match Day03.solve input with
      | one, two when one = first && two = second -> ()
      | one, two when two = second ->
          failwith
            ("Expected the first solution to be " ^ first ^ " instead got "
           ^ one)
      | _one, two ->
          failwith
            ("Expected the second solution to be " ^ second ^ " instead got "
           ^ two))
    inputs_with_counts
