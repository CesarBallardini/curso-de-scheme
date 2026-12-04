; fuentes: UA06-C4-E3
;;; propuesto
; abreviatura recibe, como dato, una expresión hecha solo con car y cdr
; anidados sobre una variable, y devuelve el símbolo c…r equivalente.
; (abreviatura '(car (cdr x))) ; ⇒ cadr
; (abreviatura '(cdr (cdr (car x)))) ; ⇒ cddar
; Usar symbol->string y string-append (y string->symbol al final).
(define (abreviatura expresion)
  ...)
;;; solucion
(define (abreviatura expresion)
  (define (letras e)
    (if (symbol? e)
        ""
        (string-append (substring (symbol->string (car e)) 1 2)
                       (letras (cadr e)))))
  (string->symbol (string-append "c" (letras expresion) "r")))
;;; pruebas
(probar "(abreviatura '(car (cdr x)))" (abreviatura '(car (cdr x))) 'cadr)
(probar "(abreviatura '(cdr (cdr (car x))))" (abreviatura '(cdr (cdr (car x)))) 'cddar)
(probar "(abreviatura '(car x))" (abreviatura '(car x)) 'car)
(probar "(abreviatura '(cdr x))" (abreviatura '(cdr x)) 'cdr)
(probar "(abreviatura '(car (car (car x))))" (abreviatura '(car (car (car x)))) 'caaar)
