; extends

; A class field that holds a function, handler = () => { }, is a method; a language server reports one too
(field_definition
  property: [
    (property_identifier)
    (private_property_identifier)
  ] @function.method
  value: [
    (arrow_function)
    (function_expression)
  ])
