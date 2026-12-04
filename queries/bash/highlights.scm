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

; [[ ... ]] and (( ... )) follow their single forms
[
  "[["
  "]]"
] @punctuation.bracket.square

[
  "(("
  "))"
] @punctuation.bracket.round

; The tokens of $(...), <(...), $((...)) and ${...} stay special
(arithmetic_expansion
  [
    "$(("
    "(("
  ] @punctuation.special
  "))" @punctuation.special)

(command_substitution
  ")" @punctuation.special)

(process_substitution
  ")" @punctuation.special)

(expansion
  "}" @punctuation.special)
