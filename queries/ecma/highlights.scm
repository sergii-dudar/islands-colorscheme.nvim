; extends

; JavaScript, TypeScript, JSX and TSX all inherit these queries.

; `new Foo()`: the class name is a type. The stock queries colour it as a function; the `constructor` method
; keeps that colour. @type.exact does not combine, so the bold of the function does not show through.
(new_expression
  constructor: (identifier) @type.exact)

; A builtin class called as a function, String(value): a language server reports a class here. BigInt and
; Symbol are not in the list: they cannot be constructed, and the server reports them as functions.
((call_expression
  function: (identifier) @type.exact)
  (#any-of? @type.exact "Array" "Boolean" "Date" "Error" "Number" "Object" "RegExp" "String"))

; Math and JSON are builtin variables for a language server, like console
((identifier) @variable.builtin
  (#any-of? @variable.builtin "JSON" "Math"))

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

; get size() { }, set size(v) { }: the name of a getter or setter is a method, as Treesitter shows it. A language
; server reports a property; the priority puts this capture above its tokens (125 to 127), and @function.exact
; does not combine, so the italic of a static property does not show through.
((method_definition
  [
    "get"
    "set"
  ]
  name: [
    (property_identifier)
    (private_property_identifier)
  ] @function.exact)
  (#set! priority 130))
