; extends

; JavaScript, TypeScript, JSX and TSX all inherit these queries.

; `new Foo()`: the class name is a type. The stock queries colour it as a function; the `constructor` method
; keeps that colour.
(new_expression
  constructor: (identifier) @type)

; A builtin class called as a function, String(value): a language server reports a class here.
((call_expression
  function: (identifier) @type.builtin)
  (#any-of? @type.builtin
    "Array" "BigInt" "Boolean" "Date" "Error" "Number" "Object" "RegExp" "String" "Symbol"))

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

; The closing brace of `${...}` stays special, like its opening
(template_substitution
  "}" @punctuation.special)
