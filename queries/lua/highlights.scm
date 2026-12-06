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

; LuaJIT's bit library is a builtin table like string and math; lua_ls reports it as one
((identifier) @module.builtin
  (#eq? @module.builtin "bit"))
