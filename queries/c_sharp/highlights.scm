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
