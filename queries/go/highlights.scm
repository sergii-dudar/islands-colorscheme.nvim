; extends

; A conversion to a builtin type, float64(x), is a type and not a function call; gopls reports a type too.
((call_expression
  function: (identifier) @type.conversion)
  (#any-of? @type.conversion
    "any" "bool" "byte" "complex128" "complex64" "error" "float32" "float64" "int" "int16" "int32" "int64"
    "int8" "rune" "string" "uint" "uint16" "uint32" "uint64" "uint8" "uintptr"))

; Brackets by type: () [] {}
[
  "("
  ")"
] @punctuation.bracket.round

[
  "["
  "]"
] @punctuation.bracket.square

[
  "{"
  "}"
] @punctuation.bracket.curly
