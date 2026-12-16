; Mechanism A only: read-hash-extend called by the block itself, under
; (hoot eval).  The runner reads one form, evaluates it, then reads the
; next, so the extension added by the first form already reads the second.
(read-hash-extend #\h
  (lambda (caracter puerto) (list 'quote (list 'hola (read puerto)))))
#h(1 2)
