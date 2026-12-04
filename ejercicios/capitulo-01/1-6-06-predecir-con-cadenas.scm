; fuentes: UA-P01-E5, UA06-C1-E2
; Predecir el valor de cada expresión, como lo escribe el intérprete:
; una cadena entre comillas, un carácter con #\ y un símbolo sin comilla.
;;; predecir
(make-string 3 #\z)                      ; ⇒ "zzz"
(string-length (make-string 4 #\-))      ; ⇒ 4
(if (char=? #\a (string-ref "casa" 1)) 'si 'no) ; ⇒ si
(if (string=? "Mate" "mate") 'iguales 'distintas) ; ⇒ distintas
(cond ((char<? #\m #\g) 'antes) ((char=? #\m #\g) 'igual) (else 'despues)) ; ⇒ despues
((if (string? "7") string-length string->number) "7") ; ⇒ 1
(string-append (if (> 2 1) "si" "no") (make-string 2 #\!)) ; ⇒ "si!!"
(string-ref "hola" 4)                    ; ⇒ error
((if (char<? #\a #\b) char-upcase char-downcase) #\q) ; ⇒ #\Q
(substring (make-string 5 #\o) 1 3)      ; ⇒ "oo"
(string #\a (if #f #\b #\c))             ; ⇒ "ac"
(if (string=? "" (make-string 0 #\x)) 'vacia 'no-vacia) ; ⇒ vacia
