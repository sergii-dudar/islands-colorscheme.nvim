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
