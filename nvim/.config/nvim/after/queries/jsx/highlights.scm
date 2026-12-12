; extends
; Match VSCode Dark+ / Dark Modern JSX rendering:
;   capitalized components (<Button>) -> @type (teal #4EC9B0), like VSCode's
;   semantic class token; lowercase intrinsics (<div>) stay @tag.builtin (blue).
; Colors are set in lua/custom/vscode-syntax.lua

(jsx_opening_element
  ((identifier) @type
    (#lua-match? @type "^[A-Z]")))

(jsx_closing_element
  ((identifier) @type
    (#lua-match? @type "^[A-Z]")))

(jsx_self_closing_element
  ((identifier) @type
    (#lua-match? @type "^[A-Z]")))

(jsx_opening_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @type))

(jsx_closing_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @type))

(jsx_self_closing_element
  (member_expression
    (identifier) @tag.builtin
    (property_identifier) @type))
