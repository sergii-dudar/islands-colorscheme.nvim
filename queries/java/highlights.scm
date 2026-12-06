; extends

; Package names in `package` and `import` lines, in qualified annotation names and in fully qualified type names.
; The stock queries leave them as plain variables, so they would get their colour only when a language
; server reports them as namespaces. Lower-case segments only: a capitalised segment is a class.
; The grammar uses scoped_identifier only for names (package, import, annotation, module directives), never for
; expressions, so no ancestor check is needed.

((scoped_identifier
  scope: (identifier) @module)
  (#lua-match? @module "^[a-z_][a-z0-9_]*$"))

((scoped_identifier
  scope: (scoped_identifier
    name: (identifier) @module))
  (#lua-match? @module "^[a-z_][a-z0-9_]*$"))

(package_declaration
  (scoped_identifier
    name: (identifier) @module))

(package_declaration
  (identifier) @module)

; import a.b.*;
((import_declaration
  (scoped_identifier
    name: (identifier) @module)
  (asterisk))
  (#lua-match? @module "^[a-z_][a-z0-9_]*$"))

; java.util.Set<String> written in code
((scoped_type_identifier
  (type_identifier) @module)
  (#lua-match? @module "^[a-z_][a-z0-9_]*$"))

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

; The closing brace of a string template stays special, like its opening `\{`
(string_interpolation
  "}" @punctuation.special)

; import static a.b.Type.member;  a lower-case member is a method (constants are ALL_CAPS), as the server
; reports it
((import_declaration
  "static"
  (scoped_identifier
    name: (identifier) @function))
  (#lua-match? @function "^[a-z]"))

; Outer.Inner.CONSTANT and Outer.Inner.method(): a capitalised name between two dots is a nested type, not a
; field. The last name of a path is left alone: it can be a constant written in CamelCase
((field_access
  object: (field_access
    field: (identifier) @type))
  (#lua-match? @type "^[A-Z][a-z]"))

((method_invocation
  object: (field_access
    field: (identifier) @type))
  (#lua-match? @type "^[A-Z][a-z]"))

; case Circle(double radius) ->  the record name of a record pattern is a type
(record_pattern
  (identifier) @type)

; Type parameters: where they are declared, and one-letter type names (T, K, V, T1) where they are used. The
; stock queries colour them as ordinary types until a language server reports them
(type_parameter
  (type_identifier) @type.parameter)

((type_identifier) @type.parameter
  (#lua-match? @type.parameter "^[A-Z]%d?$"))
