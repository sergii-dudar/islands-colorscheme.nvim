; extends

; Plain text (paragraphs, list items, table cells) has no capture of its own, so it has the general text
; colour. Below the other captures: headings and quotes keep their colours.
((inline) @prose
  (#set! priority 89))

((pipe_table_cell) @prose
  (#set! priority 89))

; An indented code block has no language, so it is one colour anyway; notes written with an indentation are
; such a block from start to end. Above its code colour; fenced blocks keep the colours of code.
((indented_code_block) @prose
  (#set! priority 101))
