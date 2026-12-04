; extends

; The stock query marks a whole signature as a function when a function definition follows it, which makes
; every type, arrow and bracket of the signature bold. The first capture takes that style off the signature
; (the theme defines @signature.haskell as an empty style that does not combine); the second gives the name its
; function colour back.
((decl/signature) @signature
  .
  (decl/function))

((decl/signature
  [
    name: (variable) @function
    names: (binding_list
      (variable) @function)
  ])
  .
  (decl/function))

; Type variables: the stock query leaves them as plain variables, so they would get their colour only when
; the language server reports them as type parameters.
(type/variable) @type.parameter

(type_params
  (variable) @type.parameter)

(quantified_variables
  (variable) @type.parameter)

; The dots of a module name (Data.Map.Strict) and of a qualifier (Map.lookup) belong to the name; the stock
; query marks them as operators, and the server reports them as part of the namespace.
(module
  "." @module)

; A function between backticks (x `div` y) is a function, as the server reports it; the stock query marks it
; as an operator. The backticks stay operators.
(infix_id
  [
    (variable) @function.call
    (qualified
      (variable) @function.call)
  ])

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

; A name with a signature and no arguments (maxItems :: Int, maxItems = 100) is a variable on its signature
; line and a function on its definition line for the stock query. It is a variable on both lines here, as the
; server reports it; the patterns after this one keep the cases that the stock query treats as functions.
((decl/signature
  name: (variable) @_name
  type: (type))
  .
  (decl/bind
    name: (variable) @variable)
  (#eq? @_name @variable))

((decl/signature
  name: (variable) @_name
  type: (function))
  .
  (decl/bind
    name: (variable) @function)
  (#eq? @_name @function))

((decl/signature
  name: (variable) @_name
  type: (type/apply
    constructor: (name) @_type)
  (#eq? @_type "IO"))
  .
  (decl/bind
    name: (variable) @function)
  (#eq? @_name @function))

(decl/bind
  name: (variable) @function
  (match
    expression: (expression/lambda)))

(decl/bind
  name: (variable) @function
  (#eq? @function "main"))
