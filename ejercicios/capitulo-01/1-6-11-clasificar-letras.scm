; fuentes: CS2500-S23-Lab2-4, CS2500-S23-Lab2-5
;;; propuesto
; 1. vocal? recibe un carácter y responde si es una vocal, mayúscula o
;    minúscula, sin tilde. Usar case y char-downcase.
(define (vocal? c)
  ...)

; 2. consonante? responde si el carácter es una letra que no es vocal.
(define (consonante? c)
  ...)

; 3. empieza-con-vocal? recibe una cadena y responde si su primer
;    carácter es una vocal. La cadena vacía no empieza con vocal.
(define (empieza-con-vocal? palabra)
  ...)
;;; solucion
(define (vocal? c)
  (case (char-downcase c)
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))

(define (consonante? c)
  (and (char-alphabetic? c)
       (not (vocal? c))))

(define (empieza-con-vocal? palabra)
  (and (> (string-length palabra) 0)
       (vocal? (string-ref palabra 0))))
;;; pruebas
(probar "a es vocal" (vocal? #\a) #t)
(probar "E es vocal" (vocal? #\E) #t)
(probar "b no es vocal" (vocal? #\b) #f)
(probar "b es consonante" (consonante? #\b) #t)
(probar "Z es consonante" (consonante? #\Z) #t)
(probar "ñ es consonante" (consonante? #\ñ) #t)
(probar "o no es consonante" (consonante? #\o) #f)
(probar "7 no es consonante" (consonante? #\7) #f)
(probar "\"arbol\" empieza con vocal" (empieza-con-vocal? "arbol") #t)
(probar "\"Uva\" empieza con vocal" (empieza-con-vocal? "Uva") #t)
(probar "\"mate\" no empieza con vocal" (empieza-con-vocal? "mate") #f)
(probar "\"\" no empieza con vocal" (empieza-con-vocal? "") #f)
