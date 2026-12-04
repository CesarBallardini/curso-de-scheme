; fuentes: CS3-fa02-mt2-PCa, CS3-fa02-mt2-PCb
;;; propuesto
; Una pareja es un par (a . b) de dos personas distintas de un grupo.
; parejas-con: las parejas de persona con cada una de otros, en orden.
; todas-las-parejas: todas las parejas de un grupo sin repetidos, cada una
; una sola vez, con la persona que está antes en el grupo a la izquierda.
; Cada función tiene una línea con un error. Corregirlas.
; (parejas-con 'ana '(beto caro)) ; ⇒ ((ana . beto) (ana . caro))
; (todas-las-parejas '(ana beto caro)) ; ⇒ ((ana . beto) (ana . caro) (beto . caro))

; firma: a (lista-de a) -> (lista-de (par-de a a))
(define (parejas-con persona otros)
  (if (null? otros)
      '()
      (cons (cons persona (car otros))
            (parejas-con (car otros) (cdr otros)))))

; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  (if (null? grupo)
      '()
      (append (parejas-con (car grupo) grupo)
              (todas-las-parejas (cdr grupo)))))
;;; solucion
; La llamada recursiva sigue con la misma persona.
; firma: a (lista-de a) -> (lista-de (par-de a a))
(define (parejas-con persona otros)
  (if (null? otros)
      '()
      (cons (cons persona (car otros))
            (parejas-con persona (cdr otros)))))

; El primero se empareja con los que vienen después de él, no con todo el
; grupo: él mismo no, y los de antes ya lo emparejaron.
; firma: (lista-de a) -> (lista-de (par-de a a))
(define (todas-las-parejas grupo)
  (if (null? grupo)
      '()
      (append (parejas-con (car grupo) (cdr grupo))
              (todas-las-parejas (cdr grupo)))))
;;; pruebas
(probar "parejas con ana" (parejas-con 'ana '(beto caro)) '((ana . beto) (ana . caro)))
(probar "con tres" (parejas-con 'x '(a b c)) '((x . a) (x . b) (x . c)))
(probar "con nadie" (parejas-con 'ana '()) '())
(probar "tres personas" (todas-las-parejas '(ana beto caro))
        '((ana . beto) (ana . caro) (beto . caro)))
(probar "dos personas" (todas-las-parejas '(ana beto)) '((ana . beto)))
(probar "una persona" (todas-las-parejas '(ana)) '())
(probar "cuántas con cinco" (length (todas-las-parejas '(a b c d e))) 10)
;;; contexto
; Las dos funciones con su error, como en el enunciado.
(define (parejas-con-error persona otros)
  (if (null? otros)
      '()
      (cons (cons persona (car otros))
            (parejas-con-error (car otros) (cdr otros)))))
(define (todas-con-error grupo)
  (if (null? grupo)
      '()
      (append (parejas-con-error (car grupo) grupo)
              (todas-con-error (cdr grupo)))))
;;; predecir
(parejas-con-error 'ana '(beto))               ; ⇒ ((ana . beto))
; Con un solo otro, el error no se nota: la llamada recursiva recibe la vacía.
(parejas-con-error 'ana '(beto caro))          ; ⇒ ((ana . beto) (beto . caro))
; La segunda pareja ya no es de ana: la llamada recursiva cambió la persona por beto.
(todas-con-error '(ana beto))                  ; ⇒ ((ana . ana) (ana . beto) (beto . beto))
; Cada persona se empareja con el grupo entero, ella misma incluida.
