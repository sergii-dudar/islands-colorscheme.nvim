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

; Named results, func f() (n int, err error): plain variables, as gopls reports them. The stock queries mark
; them as parameters.
(function_declaration
  result: (parameter_list
    (parameter_declaration
      name: (identifier) @variable)))

(method_declaration
  result: (parameter_list
    (parameter_declaration
      name: (identifier) @variable)))

(func_literal
  result: (parameter_list
    (parameter_declaration
      name: (identifier) @variable)))

; case nil: in a type switch is the constant, not a type
((type_identifier) @constant.builtin
  (#eq? @constant.builtin "nil"))

; Type parameters: where they are declared, and one-letter type names (T, K, V, T1) where they are used
(type_parameter_list
  (_
    name: (identifier) @type.parameter))

((type_identifier) @type.parameter
  (#lua-match? @type.parameter "^[A-Z]%d?$"))
