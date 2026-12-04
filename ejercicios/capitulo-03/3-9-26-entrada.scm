; fuentes: TLS-lookup-in-entry
;;; propuesto
; Una entrada guarda una tabla en dos listas del mismo largo: la de los
; nombres, sin repetidos, y la de sus valores, en el mismo orden.
; entrada: la entrada hecha con esas dos listas.
; valor-en-entrada: el valor de un nombre en la entrada, o por-omision si
; el nombre no está.
; como-tabla: la misma entrada como lista de asociación.
; (valor-en-entrada 'postre (entrada '(primero principal postre) '(sopa guiso flan)) 'nada)
; ; ⇒ flan
; (como-tabla (entrada '(x y) '(1 2))) ; ⇒ ((x . 1) (y . 2))

; Los selectores ya están escritos: entrada tiene que guardar las dos
; listas como ellos las buscan.
; firma: entrada -> (lista-de c)
(define (entrada-nombres e)
  (car e))

; firma: entrada -> (lista-de v)
(define (entrada-valores e)
  (car (cdr e)))

; firma: (conjunto-de c) (lista-de v) -> entrada
(define (entrada nombres valores)
  ...)

; firma: c entrada v -> v
(define (valor-en-entrada nombre e por-omision)
  ...)

; firma: entrada -> (tabla-de c v)
(define (como-tabla e)
  ...)
;;; solucion
; firma: entrada -> (lista-de c)
(define (entrada-nombres e)
  (car e))

; firma: entrada -> (lista-de v)
(define (entrada-valores e)
  (car (cdr e)))

; La entrada es la lista de las dos listas: su car es la de los nombres,
; y el car de su cdr, la de los valores.
; firma: (conjunto-de c) (lista-de v) -> entrada
(define (entrada nombres valores)
  (list nombres valores))

; valor-en-listas: recorre las dos listas a la par. Cuando el primer
; nombre es el buscado, su valor es el primero de los valores.
; firma: c (lista-de c) (lista-de v) v -> v
(define (valor-en-listas nombre nombres valores por-omision)
  (cond ((null? nombres) por-omision)
        ((equal? (car nombres) nombre) (car valores))
        (else (valor-en-listas nombre (cdr nombres) (cdr valores) por-omision))))

; firma: c entrada v -> v
(define (valor-en-entrada nombre e por-omision)
  (valor-en-listas nombre (entrada-nombres e) (entrada-valores e) por-omision))

; pares-de-listas: el par (nombre . valor) de cada posición.
; firma: (lista-de c) (lista-de v) -> (tabla-de c v)
(define (pares-de-listas nombres valores)
  (if (null? nombres)
      '()
      (cons (cons (car nombres) (car valores))
            (pares-de-listas (cdr nombres) (cdr valores)))))

; firma: entrada -> (tabla-de c v)
(define (como-tabla e)
  (pares-de-listas (entrada-nombres e) (entrada-valores e)))
;;; alternativa por-la-tabla
; firma: entrada -> (lista-de c)
(define (entrada-nombres e)
  (car e))

; firma: entrada -> (lista-de v)
(define (entrada-valores e)
  (car (cdr e)))

; firma: (conjunto-de c) (lista-de v) -> entrada
(define (entrada nombres valores)
  (list nombres valores))

; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: (lista-de c) (lista-de v) -> (tabla-de c v)
(define (pares-de-listas nombres valores)
  (if (null? nombres)
      '()
      (cons (cons (car nombres) (car valores))
            (pares-de-listas (cdr nombres) (cdr valores)))))

; firma: entrada -> (tabla-de c v)
(define (como-tabla e)
  (pares-de-listas (entrada-nombres e) (entrada-valores e)))

; Primero se pasa a tabla, y se busca con valor-de del texto.
; firma: c entrada v -> v
(define (valor-en-entrada nombre e por-omision)
  (valor-de nombre (como-tabla e) por-omision))
;;; pruebas
(define menu (entrada '(primero principal postre) '(sopa guiso flan)))
(probar "los nombres" (entrada-nombres menu) '(primero principal postre))
(probar "los valores" (entrada-valores menu) '(sopa guiso flan))
(probar "el primer nombre" (valor-en-entrada 'primero menu 'nada) 'sopa)
(probar "el último nombre" (valor-en-entrada 'postre menu 'nada) 'flan)
(probar "un nombre que falta" (valor-en-entrada 'bebida menu 'nada) 'nada)
(probar "la entrada vacía" (valor-en-entrada 'x (entrada '() '()) 0) 0)
(probar "valores repetidos" (valor-en-entrada 'c (entrada '(a b c) '(7 7 7)) 0) 7)
(probar "un valor que es una lista"
        (valor-en-entrada 'dias (entrada '(mes dias) '(abril (1 2 3))) '())
        '(1 2 3))
(probar "como tabla" (como-tabla menu) '((primero . sopa) (principal . guiso) (postre . flan)))
(probar "como tabla, vacía" (como-tabla (entrada '() '())) '())
;;; clasificar
; opciones: entrada, no-entrada
'((lunes martes) (feria clases))               ; ⇒ entrada
; Dos listas del mismo largo, y los nombres no se repiten.
'((lunes martes lunes) (feria clases paro))    ; ⇒ no-entrada
; El nombre lunes se repite: ¿cuál de sus dos valores daría la búsqueda?
'((lunes martes) (feria))                      ; ⇒ no-entrada
; Los largos son distintos: martes no tiene valor.
'((lunes) ((8 12) (14 18)))                    ; ⇒ no-entrada
; La segunda lista tiene dos valores y la primera un solo nombre.
'((lunes) (((8 12) (14 18))))                  ; ⇒ entrada
; Un solo nombre con un solo valor, que es una lista de dos horarios.
'(() ())                                       ; ⇒ entrada
; La entrada vacía: dos listas vacías, del mismo largo.
