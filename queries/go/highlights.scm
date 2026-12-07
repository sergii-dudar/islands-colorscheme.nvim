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

; An embedded field, sync.Mutex or *Config, is written as a type and keeps the type colour. gopls reports a
; field; the priority puts this capture above its tokens (125 to 127).
((field_declaration
  !name
  type: [
    (type_identifier) @type
    (qualified_type
      name: (type_identifier) @type)
    (generic_type
      type: [
        (type_identifier) @type
        (qualified_type
          name: (type_identifier) @type)
      ])
  ])
  (#set! priority 130))

; A name that is called keeps the function colour when gopls reports a variable, a parameter or a field that
; holds a function: defer cancel(), next(w), s.handler(x). Priority 126 is above the colour of the token type
; (125) and below the colour of a type with its kind (127, see colors/islands-dark.vim), so that a conversion
; such as Celsius(x) still becomes a type. Conversions to a builtin type and to a type parameter are left out.
((call_expression
  function: (identifier) @function.call)
  (#not-any-of? @function.call
    "any" "bool" "byte" "complex128" "complex64" "error" "float32" "float64" "int" "int16" "int32" "int64"
    "int8" "rune" "string" "uint" "uint16" "uint32" "uint64" "uint8" "uintptr")
  (#not-lua-match? @function.call "^[A-Z]%d?$")
  (#set! priority 126))

((call_expression
  function: (selector_expression
    field: (field_identifier) @function.method.call))
  (#set! priority 126))
