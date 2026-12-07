; fuentes: CS3-fa96-mt2-P2a, CS3-fa96-mt2-P2b, CS3-fa96-mt2-P2c
;;; propuesto
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; cuadrados-planos: l con cada número del primer nivel elevado al
; cuadrado; lo demás, sublistas incluidas, queda igual.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-planos l)
  (cond ((null? l) '())
        ((number? (car l))
         (cons (* (car l) (car l)) (cuadrados-planos (cdr l))))
        (else (cons (car l) (cuadrados-planos (cdr l))))))

; Alguien propone esta versión para elevar también los números de las
; sublistas, y tiene errores.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-con-errores l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cuadrados-con-errores l))
        (else (cons (cuadrados-planos (car l))
                    (cuadrados-con-errores (cdr l))))))

; A. cuadrados-profundos: l con cada número, a cualquier profundidad,
; elevado al cuadrado, y la misma forma.
; (cuadrados-profundos '(2 (x (3)) 4)) ; ⇒ (4 (x (9)) 16)
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  ...)

; B. Una lista de dos elementos, con números que cambian al elevarlos,
; con la que cuadrados-con-errores da lo mismo que cuadrados-profundos.
(define caso-bien-resuelto
  '(... ...))

; C. Una lista de dos elementos, con números que cambian al elevarlos,
; en la que cuadrados-con-errores no eleva ninguno.
(define caso-sin-cuadrados
  '(... ...))
;;; solucion
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-planos l)
  (cond ((null? l) '())
        ((number? (car l))
         (cons (* (car l) (car l)) (cuadrados-planos (cdr l))))
        (else (cons (car l) (cuadrados-planos (cdr l))))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-con-errores l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cuadrados-con-errores l))
        (else (cons (cuadrados-planos (car l))
                    (cuadrados-con-errores (cdr l))))))

; A. Las tres preguntas, con la del átomo partida en dos, como en
; sustituida: un número se eleva, otro átomo queda. Una sublista se
; procesa con la misma función, no con cuadrados-planos.
; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-profundos l)
  (cond ((null? l) '())
        ((atomo? (car l))
         (cond ((number? (car l))
                (cons (* (car l) (car l)) (cuadrados-profundos (cdr l))))
               (else (cons (car l) (cuadrados-profundos (cdr l))))))
        (else (cons (cuadrados-profundos (car l))
                    (cuadrados-profundos (cdr l))))))

; B. Dos sublistas con números en su primer nivel: cuadrados-planos
; alcanza para cada una.
(define caso-bien-resuelto
  '((2 3) (4 x)))

; C. Dos sublistas con los números un nivel más adentro:
; cuadrados-planos no los ve.
(define caso-sin-cuadrados
  '(((2)) ((3))))
;;; pruebas
(define (cuadrados-de-prueba l)
  (cond ((null? l) '())
        ((pair? (car l))
         (cons (cuadrados-de-prueba (car l)) (cuadrados-de-prueba (cdr l))))
        ((number? (car l))
         (cons (* (car l) (car l)) (cuadrados-de-prueba (cdr l))))
        (else (cons (car l) (cuadrados-de-prueba (cdr l))))))
(define (planos-de-prueba l)
  (cond ((null? l) '())
        ((number? (car l))
         (cons (* (car l) (car l)) (planos-de-prueba (cdr l))))
        (else (cons (car l) (planos-de-prueba (cdr l))))))
(define (con-errores-de-prueba l)
  (cond ((null? l) '())
        ((not (pair? (car l))) (con-errores-de-prueba l))
        (else (cons (planos-de-prueba (car l))
                    (con-errores-de-prueba (cdr l))))))
; Con un átomo en el primer nivel, la versión con errores no termina: las
; pruebas de B y C la llaman solo con dos sublistas.
(define (dos-sublistas? x)
  (and (pair? x)
       (pair? (cdr x))
       (null? (cdr (cdr x)))
       (pair? (car x))
       (pair? (car (cdr x)))))

(probar "A: el ejemplo" (cuadrados-profundos '(2 (x (3)) 4)) '(4 (x (9)) 16))
(probar "A: una lista plana" (cuadrados-profundos '(1 2 3)) '(1 4 9))
(probar "A: la lista vacía" (cuadrados-profundos '()) '())
(probar "A: sin números" (cuadrados-profundos '(a (b c))) '(a (b c)))
(probar "A: muy adentro" (cuadrados-profundos '((((5))) -3)) '((((25))) 9))
(probar "A: fracciones" (cuadrados-profundos '((1/2) (x 2/3))) '((1/4) (x 4/9)))
(probar "B: es una lista de dos sublistas" (dos-sublistas? caso-bien-resuelto) #t)
(probar "B: algún número cambia al elevarlo"
        (equal? (cuadrados-de-prueba caso-bien-resuelto) caso-bien-resuelto)
        #f)
(probar "B: la versión con errores lo resuelve bien"
        (and (dos-sublistas? caso-bien-resuelto)
             (equal? (con-errores-de-prueba caso-bien-resuelto)
                     (cuadrados-de-prueba caso-bien-resuelto)))
        #t)
(probar "C: es una lista de dos sublistas" (dos-sublistas? caso-sin-cuadrados) #t)
(probar "C: algún número cambia al elevarlo"
        (equal? (cuadrados-de-prueba caso-sin-cuadrados) caso-sin-cuadrados)
        #f)
(probar "C: la versión con errores no eleva ninguno"
        (and (dos-sublistas? caso-sin-cuadrados)
             (equal? (con-errores-de-prueba caso-sin-cuadrados) caso-sin-cuadrados))
        #t)
;;; contexto
; firma: s-expresion -> booleano
(define (atomo? x)
  (not (pair? x)))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-planos l)
  (cond ((null? l) '())
        ((number? (car l))
         (cons (* (car l) (car l)) (cuadrados-planos (cdr l))))
        (else (cons (car l) (cuadrados-planos (cdr l))))))

; firma: (lista-de s-expresion) -> (lista-de s-expresion)
(define (cuadrados-con-errores l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cuadrados-con-errores l))
        (else (cons (cuadrados-planos (car l))
                    (cuadrados-con-errores (cdr l))))))
;;; predecir
; Parte D. Con las definiciones del bloque de arriba.
(cuadrados-planos '(2 (3) x 4))        ; ⇒ (4 (3) x 16)
; Solo el primer nivel: el 2 y el 4 se elevan, la x queda, y la sublista (3) pasa entera, sin mirarla.
(cuadrados-con-errores '())            ; ⇒ ()
; La lista vacía es el único caso que la versión con errores responde sin mirar nada.
(cuadrados-con-errores '(2 (3)))       ; ⇒ no-termina
; El primero, 2, es un átomo, y la segunda cláusula llama otra vez a cuadrados-con-errores con la misma lista, no con su cdr. Esa llamada hace la misma pregunta y vuelve a llamar igual, para siempre. No hay error: cada llamada es válida, y como la llamada está en posición de cola, la memoria no crece.
