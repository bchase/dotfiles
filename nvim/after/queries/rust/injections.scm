; extends

; sqlx::query! | sqlx::query_as!
(macro_invocation
  macro: [
    (scoped_identifier name: (_) @_macro_name)
    (identifier) @_macro_name
  ]
  (token_tree
    (_)*
    [
      (raw_string_literal (string_content) @injection.content)
      (string_literal (string_content) @injection.content)
    ])
  (#any-of? @_macro_name "query" "query_unchecked" "query_as" "query_as_unchecked" "query_scalar" "query_scalar_unchecked")
  (#set! injection.language "sql")
  (#set! injection.priority 110))
