let explode (value : string) : char list =
  List.init (String.length value) (String.get value)
