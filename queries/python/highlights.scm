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

; The braces of f-strings and format specs stay special
(interpolation
  "{" @punctuation.special
  "}" @punctuation.special)

(format_expression
  "{" @punctuation.special
  "}" @punctuation.special)
