; extends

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

(bracketed_type
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

(for_lifetimes
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)
