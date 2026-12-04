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

; local x <const>
(variable_list
  (attribute
    "<" @punctuation.bracket.angle
    ">" @punctuation.bracket.angle))
