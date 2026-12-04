; fuentes: TYS-4.2-ej1, TYS-4.2-ej2
; -1 si c va antes que #\c, 0 si es #\c, y 1 si va después.
; Con if anidados:
(define (comparacion-con-c c)
  (if (char<? c #\c)
      -1
      (if (char=? c #\c)
          0
          1)))
(comparacion-con-c #\a)          ; ⇒ -1
(comparacion-con-c #\c)          ; ⇒ 0
(comparacion-con-c #\x)          ; ⇒ 1

; Lo mismo con cond: una cláusula por caso, y else para el último.
(define (comparacion-con-c-2 c)
  (cond ((char<? c #\c) -1)
        ((char=? c #\c) 0)
        (else 1)))
(comparacion-con-c-2 #\a)        ; ⇒ -1
(comparacion-con-c-2 #\c)        ; ⇒ 0
(comparacion-con-c-2 #\x)        ; ⇒ 1

; Las mayúsculas y el espacio van antes que las minúsculas.
(comparacion-con-c-2 #\C)        ; ⇒ -1
(comparacion-con-c-2 #\space)    ; ⇒ -1
(char->integer #\C)              ; ⇒ 67
(char->integer #\c)              ; ⇒ 99
