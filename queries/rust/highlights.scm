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

(bracketed_type
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

(for_lifetimes
  [
    "<"
    ">"
  ] @punctuation.bracket.angle)

; The stock queries mark constants, statics and enum variants all as @constant. ALL_CAPS names are constants
; and statics; the theme colours the remaining @constant captures as enum variants, as rust-analyzer reports
; them. The name of a macro stays a macro.
((identifier) @constant.static
  (#lua-match? @constant.static "^[A-Z][A-Z%d_]*$")
  (#not-has-parent? @constant.static macro_invocation))

; A capitalised name in front of `::` is a type, also when it is written in capitals (UINT::MAX)
((scoped_identifier
  path: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

((scoped_type_identifier
  path: (identifier) @type)
  (#lua-match? @type "^[A-Z]"))

(enum_variant
  name: (identifier) @constant)

; Self::Item, T::Output: in a type position the name after a path is a type (an associated type). The name
; of a struct-like enum variant, Status::Pending { .. }, stays a variant.
((scoped_type_identifier
  name: (type_identifier) @type) @_path
  (#not-has-parent? @_path struct_expression struct_pattern))

; 'a: the apostrophe has the colour of the lifetime name, as the server reports the two as one token
(lifetime
  "'" @attribute)

; self.0: the index of a tuple field is a field
(field_expression
  field: (integer_literal) @variable.member)

; crate and super are keywords for the server, also inside a path; so is the self that starts a path.
; @keyword.exact does not combine, so the italic of a module name does not show through.
[
  (crate)
  (super)
] @keyword.exact

(scoped_identifier
  path: (self) @keyword.exact)

(scoped_use_list
  path: (self) @keyword.exact)

; a::b::Type::Variant: the stock queries know Type::Variant only
((scoped_identifier
  path: (scoped_identifier
    name: (identifier) @type)
  name: (identifier) @constant)
  (#lua-match? @type "^[A-Z]")
  (#lua-match? @constant "^[A-Z][a-z]"))

; Meters(2): a capitalised name that is called is a tuple struct (or an enum variant, which the server
; recolours). Some, None, Ok and Err keep their own capture.
((call_expression
  function: (identifier) @type.exact)
  (#lua-match? @type.exact "^[A-Z]")
  (#not-any-of? @type.exact "Some" "None" "Ok" "Err"))

; One-letter type names (T, F, T1) are type parameters, also in front of `::` (T::default())
((type_identifier) @type.parameter
  (#lua-match? @type.parameter "^[A-Z]%d?$"))

((scoped_identifier
  path: (identifier) @type.parameter)
  (#lua-match? @type.parameter "^[A-Z]%d?$"))

; A lower-case name that is called is a function, or a closure in a variable or a parameter. rust-analyzer
; reports a closure as that variable or parameter; the priority keeps the function colour above its tokens
; (125 to 127).
((call_expression
  function: (identifier) @function.call)
  (#lua-match? @function.call "^[a-z_]")
  (#set! priority 130))

; `as` in a cast keeps the operator colour inside a macro call too, where the server reports a keyword
((type_cast_expression
  "as" @keyword.operator)
  (#set! priority 130))
