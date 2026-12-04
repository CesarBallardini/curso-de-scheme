; fuentes: ST98-Q1-3
;;; propuesto
; Un contenedor es la lista de las cargas que lleva, y un barco, la
; lista de sus contenedores.
; reemplazado: el contenedor con cada carga viejo cambiada por nuevo.
; Esta versión tiene un error: corregirla con el menor cambio posible.
; reemplazados: el barco con viejo cambiado por nuevo en cada
; contenedor, escrita con map.
; comparaciones-de-reemplazados: cuántas comparaciones con equal? hace
; reemplazados.
; (reemplazado 'arena 'grava '(arena cal arena)) ; ⇒ (grava cal grava)
; (reemplazados 'cal 'yeso '((cal arena) () (cal cal))) ; ⇒ ((yeso arena) () (yeso yeso))
; (comparaciones-de-reemplazados 'cal 'yeso '((cal arena) () (cal cal))) ; ⇒ 4

; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado viejo nuevo contenedor)
  (cond ((null? contenedor) '())
        ((equal? (car contenedor) viejo) (cons nuevo (cdr contenedor)))
        (else (cons (car contenedor) (reemplazado viejo nuevo (cdr contenedor))))))

; firma: a a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (reemplazados viejo nuevo barco)
  ...)

; firma: a a (lista-de (lista-de a)) -> natural
(define (comparaciones-de-reemplazados viejo nuevo barco)
  ...)
;;; solucion
; Al encontrar viejo se pone nuevo, y se sigue reemplazando en el resto:
; la versión con error devolvía el resto tal como estaba.
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado viejo nuevo contenedor)
  (cond ((null? contenedor) '())
        ((equal? (car contenedor) viejo)
         (cons nuevo (reemplazado viejo nuevo (cdr contenedor))))
        (else (cons (car contenedor) (reemplazado viejo nuevo (cdr contenedor))))))

; map aplica a cada contenedor el procedimiento que lo reemplaza.
; firma: a a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (reemplazados viejo nuevo barco)
  (map (lambda (contenedor) (reemplazado viejo nuevo contenedor)) barco))

; Una comparación por carga: los dos casos que no son la vacía comparan
; una vez y siguen.
; firma: a a (lista-de a) -> natural
(define (comparaciones-de-reemplazado viejo nuevo contenedor)
  (if (null? contenedor)
      0
      (+ 1 (comparaciones-de-reemplazado viejo nuevo (cdr contenedor)))))

; Las del primer contenedor, más las del resto del barco.
; firma: a a (lista-de (lista-de a)) -> natural
(define (comparaciones-de-reemplazados viejo nuevo barco)
  (if (null? barco)
      0
      (+ (comparaciones-de-reemplazado viejo nuevo (car barco))
         (comparaciones-de-reemplazados viejo nuevo (cdr barco)))))
;;; alternativa con-recursion
; firma: a a (lista-de a) -> (lista-de a)
(define (reemplazado viejo nuevo contenedor)
  (cond ((null? contenedor) '())
        ((equal? (car contenedor) viejo)
         (cons nuevo (reemplazado viejo nuevo (cdr contenedor))))
        (else (cons (car contenedor) (reemplazado viejo nuevo (cdr contenedor))))))

; La recursión que map esconde: transformar cada contenedor.
; firma: a a (lista-de (lista-de a)) -> (lista-de (lista-de a))
(define (reemplazados viejo nuevo barco)
  (if (null? barco)
      '()
      (cons (reemplazado viejo nuevo (car barco))
            (reemplazados viejo nuevo (cdr barco)))))

; Cada carga del barco se compara una vez: la suma de los largos.
; firma: a a (lista-de (lista-de a)) -> natural
(define (comparaciones-de-reemplazados viejo nuevo barco)
  (apply + (map length barco)))
;;; pruebas
; firma: natural a -> (lista-de a)
(define (copias n x)
  (if (= n 0)
      '()
      (cons x (copias (- n 1) x))))

(define barco
  '((arena cal arena) (yeso) () (cal cal cal arena) (grava arena)))

(probar "un contenedor" (reemplazado 'arena 'grava '(arena cal arena)) '(grava cal grava))
(probar "todas iguales" (reemplazado 'cal 'yeso '(cal cal cal)) '(yeso yeso yeso))
(probar "sin la carga vieja" (reemplazado 'cal 'yeso '(arena grava)) '(arena grava))
(probar "el contenedor vacío" (reemplazado 'cal 'yeso '()) '())
(probar "del ejemplo"
        (reemplazados 'cal 'yeso '((cal arena) () (cal cal)))
        '((yeso arena) () (yeso yeso)))
(probar "un barco"
        (reemplazados 'arena 'piedra barco)
        '((piedra cal piedra) (yeso) () (cal cal cal piedra) (grava piedra)))
(probar "un barco vacío" (reemplazados 'arena 'piedra '()) '())
(probar "comparaciones, del ejemplo"
        (comparaciones-de-reemplazados 'cal 'yeso '((cal arena) () (cal cal)))
        4)
(probar "comparaciones: una por carga"
        (comparaciones-de-reemplazados 'arena 'piedra barco)
        10)
(probar "n contenedores de cinco cargas: 5n"
        (map (lambda (n) (comparaciones-de-reemplazados 'a 'b (copias n '(a x a y z))))
             '(0 1 4 30))
        '(0 5 20 150))
(probar "n contenedores de n cargas: n²"
        (map (lambda (n) (comparaciones-de-reemplazados 'a 'b (copias n (copias n 'a))))
             '(1 3 12))
        '(1 9 144))
;;; contexto
(define (con-error viejo nuevo contenedor)
  (cond ((null? contenedor) '())
        ((equal? (car contenedor) viejo) (cons nuevo (cdr contenedor)))
        (else (cons (car contenedor) (con-error viejo nuevo (cdr contenedor))))))
;;; predecir
(con-error 'arena 'grava '(cal arena yeso)) ; ⇒ (cal grava yeso)
; Una sola arena: la cambia, y el resto queda como estaba, que es lo correcto.
(con-error 'arena 'grava '(cal yeso)) ; ⇒ (cal yeso)
; Sin arena, recorre todo el contenedor sin cambiar nada: también correcto.
(con-error 'arena 'grava '(arena cal arena)) ; ⇒ (grava cal arena)
; Dos arenas: cambia la primera y devuelve el resto sin mirarlo. La segunda arena queda.
;;; clasificar
; opciones: con cualquier contenedor, con los que tienen la carga vieja a lo sumo una vez, con los que no tienen la carga vieja, con ninguno
"¿Con qué contenedores da el resultado correcto la versión con error?" ; ⇒ con los que tienen la carga vieja a lo sumo una vez
; Después de la primera aparición ya no reemplaza: si no hay otra, el resultado es el correcto.
;;; clasificar
; opciones: constante, logarítmico, lineal, cuadrático, exponencial
"Las comparaciones de reemplazados, con n contenedores de cinco cargas cada uno." ; ⇒ lineal
; 5n: una por carga.
"Las comparaciones de reemplazados, con n contenedores de n cargas cada uno." ; ⇒ cuadrático
; n · n cargas, una comparación cada una.
"Las comparaciones de la versión con recursión, con n contenedores de cinco cargas cada uno." ; ⇒ lineal
; Las mismas que con map: map es esa recursión, con el procedimiento como argumento.
"Las comparaciones de la versión con error, con un contenedor de n cargas que empieza con la carga vieja." ; ⇒ constante
; Una sola: encuentra la carga vieja enseguida y devuelve el resto sin mirarlo. Trabaja menos porque hace menos de lo pedido.
