; fuentes: CA-9.1, CA-9.3, CA-9.5
;;; propuesto
; Del ejemplo 5-7-secuencias-por-mensajes: dos representaciones de las
; secuencias y su interfaz.
; firma: entero entero -> secuencia
(define (secuencia-entre a b)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (> a b))
      ((primero) a)
      ((resto) (secuencia-entre (+ a 1) b))
      ((largo) (if (> a b) 0 (+ (- b a) 1)))
      (else 'mensaje-desconocido))))

; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; A. La lista de los elementos de s, en orden, usando solo
; secuencia-vacia?, secuencia-primero y secuencia-resto.
; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  ...)

; C. secuencia-de-lista con un mensaje más, elemento: un procedimiento
; que recibe un índice i (desde 0) y devuelve el elemento i, o el
; símbolo fuera-de-rango si la secuencia no tiene ese lugar.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista (cdr l)))
      ((largo) (length l))
      ((elemento) ...)
      (else 'mensaje-desconocido))))

; El selector del mensaje nuevo.
; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ...)

; B. La secuencia vacía, hecha con secuencia-de-lista.
; firma: secuencia
(define sin-elementos
  ...)
;;; solucion
; firma: entero entero -> secuencia
(define (secuencia-entre a b)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (> a b))
      ((primero) a)
      ((resto) (secuencia-entre (+ a 1) b))
      ((largo) (if (> a b) 0 (+ (- b a) 1)))
      (else 'mensaje-desconocido))))

; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; A. La misma forma que copiar una lista (sección 3.3), con la interfaz
; de las secuencias en lugar de null?, car y cdr.
; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  (if (secuencia-vacia? s)
      '()
      (cons (secuencia-primero s)
            (lista-de-secuencia (secuencia-resto s)))))

; C. El mensaje elemento no devuelve un elemento: devuelve la función
; que, dado el índice, lo busca en la lista.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista (cdr l)))
      ((largo) (length l))
      ((elemento)
       (lambda (i)
         (if (and (<= 0 i) (< i (length l)))
             (list-ref l i)
             'fuera-de-rango)))
      (else 'mensaje-desconocido))))

; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ((s 'elemento) i))

; B. Un valor, no un procedimiento sin argumentos: sin estado, una
; función sin argumentos daría siempre la misma secuencia.
; firma: secuencia
(define sin-elementos
  (secuencia-de-lista '()))
;;; alternativa con-acumulador
; firma: entero entero -> secuencia
(define (secuencia-entre a b)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (> a b))
      ((primero) a)
      ((resto) (secuencia-entre (+ a 1) b))
      ((largo) (if (> a b) 0 (+ (- b a) 1)))
      (else 'mensaje-desconocido))))

; firma: secuencia -> booleano
(define (secuencia-vacia? s)
  (s 'vacia?))

; firma: secuencia -> a
(define (secuencia-primero s)
  (s 'primero))

; firma: secuencia -> secuencia
(define (secuencia-resto s)
  (s 'resto))

; firma: secuencia -> natural
(define (secuencia-largo s)
  (s 'largo))

; A, con un proceso iterativo (sección 3.7): los elementos se juntan al
; revés en vistos, y al final se da vuelta la lista.
; firma: secuencia -> (lista-de a)
(define (lista-de-secuencia s)
  (let recorrido ((s s) (vistos '()))
    (if (secuencia-vacia? s)
        (reverse vistos)
        (recorrido (secuencia-resto s) (cons (secuencia-primero s) vistos)))))

; C, sin length: la lista se recorre una sola vez, contando hacia atrás
; el índice. Si la lista se acaba antes, el índice está fuera de rango.
; firma: (lista-de a) -> secuencia
(define (secuencia-de-lista l)
  (lambda (mensaje)
    (case mensaje
      ((vacia?) (null? l))
      ((primero) (car l))
      ((resto) (secuencia-de-lista (cdr l)))
      ((largo) (length l))
      ((elemento)
       (lambda (i)
         (let buscado ((resto l) (i i))
           (cond ((or (< i 0) (null? resto)) 'fuera-de-rango)
                 ((= i 0) (car resto))
                 (else (buscado (cdr resto) (- i 1)))))))
      (else 'mensaje-desconocido))))

; firma: secuencia entero -> (o a simbolo)
(define (secuencia-elemento s i)
  ((s 'elemento) i))

; firma: secuencia
(define sin-elementos
  (secuencia-de-lista '()))
;;; pruebas
(probar "lista de una secuencia entre dos enteros"
        (lista-de-secuencia (secuencia-entre 3 7))
        '(3 4 5 6 7))
(probar "lista de una secuencia entre vacía" (lista-de-secuencia (secuencia-entre 5 4)) '())
(probar "lista de una secuencia hecha de una lista"
        (lista-de-secuencia (secuencia-de-lista '(sol mar 4)))
        '(sol mar 4))
(probar "lista del resto" (lista-de-secuencia (secuencia-resto (secuencia-entre 1 4))) '(2 3 4))
(probar "una secuencia hecha a mano, que no sabe su largo"
        (lista-de-secuencia
         (lambda (mensaje)
           (case mensaje
             ((vacia?) #f)
             ((primero) 'unico)
             ((resto) (secuencia-entre 1 0))
             (else 'mensaje-desconocido))))
        '(unico))
(probar "sin-elementos está vacía" (secuencia-vacia? sin-elementos) #t)
(probar "sin-elementos tiene largo 0" (secuencia-largo sin-elementos) 0)
(probar "sin-elementos da la lista vacía" (lista-de-secuencia sin-elementos) '())
(probar "sin-elementos responde mensajes" (sin-elementos 'ultimo) 'mensaje-desconocido)
(probar "elemento 0" (secuencia-elemento (secuencia-de-lista '(e f g)) 0) 'e)
(probar "el último elemento" (secuencia-elemento (secuencia-de-lista '(e f g)) 2) 'g)
(probar "índice igual al largo" (secuencia-elemento (secuencia-de-lista '(e f g)) 3) 'fuera-de-rango)
(probar "índice negativo" (secuencia-elemento (secuencia-de-lista '(e f g)) -1) 'fuera-de-rango)
(probar "ningún índice en la vacía" (secuencia-elemento sin-elementos 0) 'fuera-de-rango)
(probar "elemento del resto"
        (secuencia-elemento (secuencia-resto (secuencia-de-lista '(10 20 30))) 1)
        30)
(probar "el mensaje elemento da un procedimiento"
        (procedure? ((secuencia-de-lista '(7 8)) 'elemento))
        #t)
(probar "dos secuencias a la vez"
        (let ((p (secuencia-de-lista '(a b)))
              (q (secuencia-de-lista '(x y z))))
          (list (secuencia-elemento p 1) (secuencia-elemento q 2) (secuencia-elemento p 2)))
        '(b z fuera-de-rango))
