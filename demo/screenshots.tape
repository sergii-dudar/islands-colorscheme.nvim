# Screenshots for the README. Run this tape with demo/render.sh.
#
# The tape takes full frames of a real Neovim session: the config of this machine, jdtls and the
# Spring Boot language server. render.sh cuts the pictures of the README out of these frames.
# VHS takes a screenshot only while it records, so the tape records a moment around each one:
# `raw/session.gif` is a leftover that render.sh removes.
#
# Screen: 133 columns x 37 rows. The file tree has 40 columns, and the text of the editor starts at
# column 48. Row 0 is the window bar, so line `topline` of a file is on row 1.
# Keys of my config: <leader>e shows the current file in Neo-tree, <leader>/ opens the grep picker.

Output raw/session.gif

Set Shell "bash"
Set FontFamily "CaskaydiaCove Nerd Font"
Set FontSize 32
Set Width 2560
Set Height 1440
Set Padding 0
Set TypingSpeed 10ms
Set Framerate 10

Hide
Type "cd $DEMO_PROJECT && clear && nvim -i NONE '+set scrolloff=0' src/main/java/com/acme/order/OrderService.java" Enter
Sleep 35s
Space
Type "e"
Sleep 3s

# overview.png, symbols.png and file-tree.png: the cursor is on `total`
Type ":call winrestview({'topline': 7, 'lnum': 30, 'col': 13})" Enter
Sleep 4s
Show
Screenshot raw/overview.png
Sleep 300ms
Hide

# javadoc.png (lines 10 to 22) and semantic-highlighting.png (lines 22 to 32)
Type ":e src/main/java/com/acme/order/PriceCalculator.java" Enter
Sleep 1s
Type ":call winrestview({'topline': 7, 'lnum': 38, 'col': 0})" Enter
Sleep 5s
Show
Screenshot raw/calculator-top.png
Sleep 300ms
Hide

# brackets.png (lines 34 to 45)
Type ":call winrestview({'topline': 31, 'lnum': 49, 'col': 0})" Enter
Sleep 3s
Show
Screenshot raw/calculator-end.png
Sleep 300ms
Hide

# spring-strings.png (lines 20 to 31)
Type ":e src/main/java/com/acme/order/OrderCleanup.java" Enter
Sleep 1s
Type ":call winrestview({'topline': 17, 'lnum': 37, 'col': 0})" Enter
Sleep 7s
Show
Screenshot raw/cleanup.png
Sleep 300ms
Hide

# diagnostics.png (lines 5 to 13): a statement after `return` is an error
Type ":e src/main/java/com/acme/order/Vat.java" Enter
Sleep 1s
Type ":call append(11, '        vat = 0;')" Enter
Sleep 6s
Show
Screenshot raw/vat.png
Sleep 300ms
Hide
Type ":e!" Enter
Sleep 1s

# picker.png: grep in the project. The picker comes before the completion menu, because my config
# saves a changed buffer when another window takes the focus.
Type ":e src/main/java/com/acme/order/PriceCalculator.java" Enter
Sleep 1s
Type ":call winrestview({'topline': 20, 'lnum': 23, 'col': 0})" Enter
Sleep 2s
Space
Type "/"
Sleep 1500ms
Type@60ms "findLarge"
Sleep 3s
Show
Screenshot raw/picker.png
Sleep 300ms
Hide
Escape
Sleep 500ms
Escape
Sleep 1s

# completion.png: the methods of a list
Type "o"
Sleep 500ms
Type@120ms "items.s"
Sleep 4s
Show
Screenshot raw/completion.png
Sleep 300ms
Hide
Escape
Sleep 500ms

Type ":qa!" Enter
Sleep 2s
