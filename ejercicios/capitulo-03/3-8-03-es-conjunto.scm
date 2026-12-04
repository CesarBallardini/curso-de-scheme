; fuentes: UA-P03-E2b, CS017-F17-HW5-4
;;; propuesto
; todos-distintos?: si ningún elemento de l aparece dos veces.
; cifras-distintas?: si las cifras de un natural son todas distintas.
; pertenece? (3.2) y cifras-al-reves ya están escritas.
; (todos-distintos? '("Ana" "Bruno" "Ana")) ; ⇒ #f
; (cifras-distintas? 2048) ; ⇒ #t
; (cifras-distintas? 2026) ; ⇒ #f

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; cifras-al-reves: las cifras de n, de la última a la primera.
; firma: natural -> (lista-de natural)
(define (cifras-al-reves n)
  (if (< n 10)
      (list n)
      (cons (remainder n 10) (cifras-al-reves (quotient n 10)))))

; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  ...)

; firma: natural -> booleano
(define (cifras-distintas? n)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: natural -> (lista-de natural)
(define (cifras-al-reves n)
  (if (< n 10)
      (list n)
      (cons (remainder n 10) (cifras-al-reves (quotient n 10)))))

; Un primero que vuelve a aparecer en el resto basta para responder #f.
; firma: (lista-de a) -> booleano
(define (todos-distintos? l)
  (cond ((null? l) #t)
        ((pertenece? (car l) (cdr l)) #f)
        (else (todos-distintos? (cdr l)))))

; El orden de las cifras no cambia la respuesta.
; firma: natural -> booleano
(define (cifras-distintas? n)
  (todos-distintos? (cifras-al-reves n)))
;;; pruebas
(probar "un nombre repetido" (todos-distintos? '("Ana" "Bruno" "Ana")) #f)
(probar "todos distintos" (todos-distintos? '(c a f e)) #t)
(probar "la vacía" (todos-distintos? '()) #t)
(probar "repetidos al final" (todos-distintos? '(1 2 3 4 4)) #f)
(probar "cifras distintas" (cifras-distintas? 2048) #t)
(probar "un 2 repetido" (cifras-distintas? 2026) #f)
(probar "una cifra" (cifras-distintas? 7) #t)
(probar "ceros" (cifras-distintas? 100) #f)
;;; clasificar
; opciones: constante, lineal, cuadrático
"Con una lista sin repetidos de n elementos, ¿cómo crece la cantidad de comparaciones de todos-distintos? cuando n crece?" ; ⇒ cuadrático
; Cada elemento se busca en el resto entero sin encontrarlo: el primero hace n - 1 comparaciones, el segundo n - 2, y así. La suma es n(n - 1)/2, que crece como n². Es una conjetura: la sección 3.10 cuenta las comparaciones.
"Con una lista de n elementos cuyos dos primeros son iguales, ¿cómo crece la cantidad de comparaciones?" ; ⇒ constante
; La primera búsqueda encuentra el repetido en la primera comparación, y la respuesta es #f sin mirar el resto.
"Con una lista de n elementos cuyos dos últimos son iguales, y los demás distintos, ¿cómo crece la cantidad de comparaciones?" ; ⇒ cuadrático
; Hasta llegar al final, cada elemento se busca en todo el resto sin encontrarlo, como en una lista sin repetidos.
