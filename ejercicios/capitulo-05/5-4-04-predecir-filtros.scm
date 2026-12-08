; fuentes: CS3-fa00-f-P5a, CS3-sp01-f-P1d, CS3-fa02-f-P1d
;;; contexto
; filtrar, alguno? y todos?, de la sección 5.4, y rechazados, del
; ejercicio 5-4-01.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (alguno? p l)
  (if (null? l)
      #f
      (or (p (car l)) (alguno? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> booleano
(define (todos? p l)
  (if (null? l)
      #t
      (and (p (car l)) (todos? p (cdr l)))))

; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

(define numeros '(12 5 30 7 18 0))
(define palabras '("sol" "luna" "mar" "estrella" "rio"))
;;; predecir
(todos? (lambda (x) (> x 3)) '(4 7 5))         ; ⇒ #t
; Los tres son mayores que 3.
(todos? (lambda (x) (> x 3)) '(4 3 9))         ; ⇒ #f
; 3 no es mayor que 3: todos? se detiene ahí y no mira el 9.
(todos? (lambda (x) (> x 3)) '())              ; ⇒ #t
; En la vacía no hay ningún elemento que no sea mayor que 3: todos cumplen.
(alguno? (lambda (x) (> x 3)) '())             ; ⇒ #f
; En la vacía no hay ninguno que cumpla.
(filtrar (lambda (x) x) '("" () 0 #f no))      ; ⇒ ("" () 0 no)
; La pregunta es el elemento mismo, y en Scheme solo #f es falso: la cadena vacía, la lista vacía y el 0 cuentan como verdaderos y se quedan.
(length (filtrar (lambda (x) x) (list "" '() 0 #f car)))
                                               ; ⇒ 4
; car es un procedimiento, que también es un valor verdadero: quedan cuatro de cinco. Se pregunta el largo porque un procedimiento se escribe distinto en cada intérprete.
(length (filtrar procedure? (list car 'car "car" cdr)))
                                               ; ⇒ 2
; car y cdr, sin cita, son procedimientos; el símbolo car y la cadena "car" no lo son.
(filtrar (lambda (x) (not x)) '(1 #f 2 #f))    ; ⇒ (#f #f)
; Ahora quedan los falsos: los dos #f.
(alguno? (lambda (x) (member x '(c d))) '(a c b))
                                               ; ⇒ (c d)
; alguno? devuelve lo que devuelve la pregunta, y member devuelve la cola desde c, no #t.
(alguno? (lambda (x) (member x '(c d))) '(a b))
                                               ; ⇒ #f
; Ninguno está en (c d): la pregunta da #f cada vez, y la vacía también.
(todos? (lambda (x) (member x '(a b c))) '(c a))
                                               ; ⇒ #t
; Las dos preguntas dan colas, pero el último and es con el #t de la vacía: todos? termina en #t.
(alguno? (lambda (x) (> x 3)) '(1 5 a))        ; ⇒ #t
; alguno? se detiene en el 5 y nunca compara el símbolo a con 3.
(filtrar (lambda (x) (> x 3)) '(1 5 a))        ; ⇒ error
; filtrar pregunta a todos los elementos, y (> 'a 3) es un error.
(todos? (lambda (x) (> x 3)) '(1 a))           ; ⇒ #f
; El 1 ya falla, y todos? no llega al símbolo.
(map even? '(1 2 3 4))                         ; ⇒ (#f #t #f #t)
; map da una respuesta por elemento, no los elementos que cumplen.
(filtrar even? '(1 2 3 4))                     ; ⇒ (2 4)
; filtrar se queda con los que responden que sí.
(filtrar even?)                                ; ⇒ error
; filtrar recibe dos argumentos, el predicado y la lista.
(filtrar '(1 2 3 4) even?)                     ; ⇒ error
; Los argumentos al revés: (p (car l)) intenta aplicar la lista.
(rechazados (lambda (x) (> x 3)) '(4 1 7 3))   ; ⇒ (1 3)
; Los que no son mayores que 3, en su orden.
(rechazados (lambda (x) x) '(a #f b #f))       ; ⇒ (#f #f)
; Los que no son verdaderos: solo los #f.
(filtrar even? (rechazados even? '(1 2 3 4)))  ; ⇒ ()
; rechazados deja los impares, y entre ellos no hay ningún par.
;;; escribir
; Completar la pregunta para que de numeros o de palabras quede
; exactamente la sublista pedida.
; ? Con filtrar y una lambda, de numeros, la sublista (12 30 18).
(filtrar (lambda (x) (> x 10)) numeros)
; Los mayores que 10. (> x 7) también sirve con estos datos, y cualquier otro umbral entre 7 y 11.
; ? Con filtrar, de numeros, la sublista (5 7).
(filtrar odd? numeros)
; Los impares. (lambda (x) (< 0 x 10)) da lo mismo con estos datos.
; ? Con filtrar, de numeros, la sublista (12 30 18 0).
(filtrar even? numeros)
; El 0 es par: (remainder 0 2) es 0.
; ? Con rechazados, de numeros, la sublista (5 7).
(rechazados even? numeros)
; Los que no son pares: la misma sublista que con odd?, con la pregunta al revés.
; ? Con filtrar y una lambda, de palabras, la sublista ("luna" "estrella").
(filtrar (lambda (s) (> (string-length s) 3)) palabras)
; Las de más de tres letras.
; ? Con rechazados y una lambda, de palabras, la sublista ("sol" "mar" "rio").
(rechazados (lambda (s) (> (string-length s) 3)) palabras)
; La pregunta de la fila anterior, pasada a rechazados, deja las otras.
