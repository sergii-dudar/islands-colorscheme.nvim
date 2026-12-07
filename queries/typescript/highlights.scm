; extends

; Angle brackets of generics; round, square and curly brackets come from the ecma queries.
(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

; The closing brace of `${...}` in a template type stays special
(template_type
  "}" @punctuation.special)

; `as const`: the keyword. The TypeScript servers report it as a type; the priority puts this capture above
; the server's tokens (125 to 127), and @keyword.exact does not combine with the italic of that type.
((as_expression
  "const" @keyword.exact)
  (#set! priority 130))

; Type parameters: where they are declared, and one-letter type names (T, K, V, T1) where they are used
(type_parameter
  name: (type_identifier) @type.parameter)

((type_identifier) @type.parameter
  (#lua-match? @type.parameter "^[A-Z]%d?$"))

; Getters and setters in an interface and in an abstract class, as in the ecma queries
((method_signature
  [
    "get"
    "set"
  ]
  name: [
    (property_identifier)
    (private_property_identifier)
  ] @function.exact)
  (#set! priority 130))

((abstract_method_signature
  [
    "get"
    "set"
  ]
  name: [
    (property_identifier)
    (private_property_identifier)
  ] @function.exact)
  (#set! priority 130))

; A class field that holds a function, handler = () => { }, is a method; a language server reports one too
(public_field_definition
  name: [
    (property_identifier)
    (private_property_identifier)
  ] @function.method
  value: [
    (arrow_function)
    (function_expression)
  ])
