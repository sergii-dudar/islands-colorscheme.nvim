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
