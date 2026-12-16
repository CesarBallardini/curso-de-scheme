; Edge cases of reading #prolog{ ... } in a block (mechanisms A and B):
; a character literal #\p, a string and a comment that contain the text
; #prolog{, a block comment, and a Prolog block nested in a quasiquote.
(list #\p "#prolog{ no } es Prolog" '|#prolog{|)   ; #prolog{ in a comment
#| #prolog{ in a block comment |#
(define anidado `(antes ,(car #prolog{ p(X, [a | Y]). }) despues))
anidado
