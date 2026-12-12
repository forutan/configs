; extends
; Split word-operators to match VSCode Dark+ / Dark Modern:
;   typeof / instanceof / in  -> keyword.operator.expression  (blue #569CD6)
;   new / delete              -> keyword.operator.new         (purple #C586C0)
; Colors are set in lua/custom/vscode-syntax.lua

[
  "in"
  "instanceof"
  "typeof"
] @keyword.operator.expression

[
  "new"
  "delete"
] @keyword.operator.new

; `default` in `export default` / `switch default` -> purple (VSCode keyword.control)
"default" @keyword.control.default
