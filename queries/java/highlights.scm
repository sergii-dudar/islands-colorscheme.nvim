; extends

; Package names in `package` and `import` lines, in qualified annotation names and in fully qualified type names.
; The stock queries leave them as plain variables, so they would get their colour only when a language
; server reports them as namespaces. Lower-case segments only: a capitalised segment is a class.

((scoped_identifier
  scope: (identifier) @module)
  (#lua-match? @module "^[a-z_][a-z0-9_]*$")
  (#has-ancestor? @module package_declaration import_declaration marker_annotation annotation))

((scoped_identifier
  scope: (scoped_identifier
    name: (identifier) @module))
  (#lua-match? @module "^[a-z_][a-z0-9_]*$")
  (#has-ancestor? @module package_declaration import_declaration marker_annotation annotation))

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
