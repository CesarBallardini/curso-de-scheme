; fuentes: PDR-RES-013, PDR-RES-014, FRSF-guia2-ej14, FRSF-guia2-ej15, HtDP2e-ej-400, CS3-fa04-mt1-P4b, MIC-6.2.i-iii
;;; propuesto
; prefijo?: si los elementos de p son los primeros de l, en el mismo orden.
; sufijo?: si los elementos de s son los últimos de l, en el mismo orden.
; uno-prefijo-del-otro?: si a es prefijo de b o b es prefijo de a.
; siguiente-al-prefijo: el elemento de l que sigue a p, si p es prefijo
; de l; si no lo es, o si no sigue nada, #f.
; empieza-con?: si la oración empieza con las palabras x e y, en ese orden.
; reversa ya está escrita.
; (prefijo? '(a c) '(a c g t)) ; ⇒ #t
; (sufijo? '(g t) '(a c g t)) ; ⇒ #t
; (siguiente-al-prefijo '(a c) '(a c g t)) ; ⇒ g
; (empieza-con? 'hace 'calor '(hace calor hoy)) ; ⇒ #t

; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  ...)

; firma: (lista-de a) (lista-de a) -> booleano
(define (sufijo? s l)
  ...)

; firma: (lista-de a) (lista-de a) -> booleano
(define (uno-prefijo-del-otro? a b)
  ...)

; firma: (lista-de a) (lista-de a) -> (a o #f)
(define (siguiente-al-prefijo p l)
  ...)

; firma: simbolo simbolo (lista-de simbolo) -> booleano
(define (empieza-con? x y oracion)
  ...)
;;; solucion
; firma: (lista-de a) -> (lista-de a)
(define (reversa l)
  (if (null? l)
      '()
      (append (reversa (cdr l)) (list (car l)))))

; La vacía es prefijo de cualquier lista; nada que no sea vacío es prefijo
; de la vacía; y si no, los primeros tienen que coincidir.
; firma: (lista-de a) (lista-de a) -> booleano
(define (prefijo? p l)
  (cond ((null? p) #t)
        ((null? l) #f)
        ((equal? (car p) (car l)) (prefijo? (cdr p) (cdr l)))
        (else #f)))

; Un sufijo de l es un prefijo de l dada vuelta.
; firma: (lista-de a) (lista-de a) -> booleano
(define (sufijo? s l)
  (prefijo? (reversa s) (reversa l)))

; firma: (lista-de a) (lista-de a) -> booleano
(define (uno-prefijo-del-otro? a b)
  (or (prefijo? a b) (prefijo? b a)))

; firma: (lista-de a) (lista-de a) -> (a o #f)
(define (siguiente-al-prefijo p l)
  (cond ((null? l) #f)
        ((null? p) (car l))
        ((equal? (car p) (car l)) (siguiente-al-prefijo (cdr p) (cdr l)))
        (else #f)))

; firma: simbolo simbolo (lista-de simbolo) -> booleano
(define (empieza-con? x y oracion)
  (prefijo? (list x y) oracion))
;;; pruebas
(probar "prefijo" (prefijo? '(a c) '(a c g t)) #t)
(probar "la vacía es prefijo" (prefijo? '() '(a c)) #t)
(probar "no es prefijo" (prefijo? '(c g) '(a c g t)) #f)
(probar "más largo que la lista" (prefijo? '(a c g) '(a c)) #f)
(probar "sufijo" (sufijo? '(g t) '(a c g t)) #t)
(probar "no es sufijo" (sufijo? '(a c) '(a c g t)) #f)
(probar "la lista es sufijo de sí misma" (sufijo? '(1 2) '(1 2)) #t)
(probar "uno del otro" (uno-prefijo-del-otro? '(1 2 3) '(1 2)) #t)
(probar "ni uno ni otro" (uno-prefijo-del-otro? '(1 2) '(1 3)) #f)
(probar "el siguiente" (siguiente-al-prefijo '(a c) '(a c g t)) 'g)
(probar "no sigue nada" (siguiente-al-prefijo '(a c) '(a c)) #f)
(probar "no es prefijo, sin siguiente" (siguiente-al-prefijo '(t) '(a c)) #f)
(probar "empieza con" (empieza-con? 'hace 'calor '(hace calor hoy)) #t)
(probar "no empieza con" (empieza-con? 'hace 'frio '(hace calor hoy)) #f)
(probar "oración corta" (empieza-con? 'hola 'che '(hola)) #f)
