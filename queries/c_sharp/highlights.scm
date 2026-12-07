; extends

; Attribute names keep the annotation colour, as annotations do in Java. OmniSharp reports them as classes;
; the priority puts this capture above the server's tokens (125 to 127).
((attribute
  name: (identifier) @attribute)
  (#set! priority 130))

; Namespace names in `using` lines, as in `namespace` declarations. The stock queries mark them as types.
(using_directive
  (identifier) @module)

((qualified_name
  (identifier) @module)
  (#has-ancestor? @module using_directive))

; using static System.Math;  the last segment is a type
(using_directive
  "static"
  (qualified_name
    name: (identifier) @type))

; using Alias = System.Text.StringBuilder;  the alias and the last segment are types
(using_directive
  name: (identifier) @type.definition
  (qualified_name
    name: (identifier) @type))

(using_directive
  name: (identifier) @type.definition
  (identifier) @type)

; using Dict = System.Collections.Generic.Dictionary<string, int>;  the same with a generic type
(using_directive
  name: (identifier) @type.definition)

(using_directive
  name: (identifier)
  (qualified_name
    name: (generic_name
      (identifier) @type)))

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

(type_parameter_list
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

(type_argument_list
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

; The braces of an interpolated string stay special
(interpolation_brace) @punctuation.special

; A name that is called keeps the function colour, also when it is a delegate in a local variable, a parameter
; or a field. OmniSharp reports a delegate as that variable; the priority puts this capture above its tokens
; (125 to 127).
((invocation_expression
  function: (identifier) @function.method.call)
  (#set! priority 130))
