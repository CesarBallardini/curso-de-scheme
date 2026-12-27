; fuentes: HtDP2e-ej-229, HtDP2e-ej-379, HtDP2e-ej-380, HtDP2e-ej-109
;;; propuesto
; Un autómata reconoce las palabras que siguen una pauta: empiezan con a,
; siguen con b o c, cualquier cantidad de veces, y terminan con d: "ad",
; "abcbd".
; Sus estados son espera-a (el inicial), espera-bcd y terminado.
; 1. pauta: su tabla de transiciones, con claves (estado letra); las
;    letras son caracteres. sigue-la-pauta?: si una cadena lleva al
;    autómata, desde espera-a, al estado terminado.
; 2. casos-de-estado-siguiente: una lista de casos de prueba de
;    estado-siguiente con la tabla pauta, cada uno una lista
;    (estado letra esperado). El botón Verificar los ejecuta contra
;    cuatro versiones equivocadas de estado-siguiente: una que no mira la letra, una que
;    no mira el estado, una que devuelve el mismo estado cuando no hay
;    transición, y una que busca la clave con assq. Cada versión
;    equivocada tiene que fallar en al menos un caso.
; 3. tabla-expandida: la tabla de transiciones que describe una lista
;    de reglas (estado letras siguiente), con un par por cada letra de
;    cada regla, en el orden de las reglas y de sus letras. Así se
;    escribe una sola regla para «b o c», y estado-siguiente no cambia.
; (estado-final 'espera-a (string->list "abbcd") pauta) ; ⇒ terminado
; (sigue-la-pauta? "ad") ; ⇒ #t

; valor-de, estado-siguiente y estado-final, del texto, ya están
; escritas.
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

; firma: (tabla-de (lista simbolo caracter) simbolo)
(define pauta
  '(...))

; firma: cadena -> booleano
(define (sigue-la-pauta? texto)
  ...)

; firma: (lista-de (lista simbolo caracter estado))
(define casos-de-estado-siguiente
  '(...))

(define reglas-de-la-pauta
  '((espera-a (#\a) espera-bcd)
    (espera-bcd (#\b #\c) espera-bcd)
    (espera-bcd (#\d) terminado)))

; firma: (lista-de (lista estado (lista-de entrada) estado)) -> (tabla-de (lista estado entrada) estado)
(define (tabla-expandida reglas)
  ...)
;;; solucion
; firma: c (tabla-de c v) v -> v
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

; firma: estado entrada (tabla-de (lista estado entrada) estado) -> estado
(define (estado-siguiente estado entrada tabla)
  (valor-de (list estado entrada) tabla 0))

; firma: estado (lista-de entrada) (tabla-de (lista estado entrada) estado) -> estado
(define (estado-final estado entradas tabla)
  (if (null? entradas)
      estado
      (estado-final (estado-siguiente estado (car entradas) tabla)
                    (cdr entradas)
                    tabla)))

; Una flecha por par. Las letras que faltan van al 0, el estado de error
; del que no se sale.
; firma: (tabla-de (lista simbolo caracter) simbolo)
(define pauta
  '(((espera-a #\a) . espera-bcd)
    ((espera-bcd #\b) . espera-bcd)
    ((espera-bcd #\c) . espera-bcd)
    ((espera-bcd #\d) . terminado)))

; firma: cadena -> booleano
(define (sigue-la-pauta? texto)
  (eq? (estado-final 'espera-a (string->list texto) pauta) 'terminado))

; Un caso por cada error que hay que descubrir: una transición que
; existe (la versión con assq no la encuentra), una letra que no sale
; del estado pero sí de otro (la que no mira el estado la encuentra),
; una letra que sale del estado hacia otro lado (la que no mira la
; letra toma la primera flecha del estado), y estados sin la
; transición (la que devuelve el mismo estado no da 0).
; firma: (lista-de (lista simbolo caracter estado))
(define casos-de-estado-siguiente
  '((espera-a #\a espera-bcd)
    (espera-bcd #\c espera-bcd)
    (espera-bcd #\d terminado)
    (espera-a #\b 0)
    (terminado #\d 0)
    (espera-bcd #\x 0)))

(define reglas-de-la-pauta
  '((espera-a (#\a) espera-bcd)
    (espera-bcd (#\b #\c) espera-bcd)
    (espera-bcd (#\d) terminado)))

; pares-de-regla: los pares de una regla, uno por letra.
; firma: estado (lista-de entrada) estado -> (tabla-de (lista estado entrada) estado)
(define (pares-de-regla estado entradas siguiente)
  (if (null? entradas)
      '()
      (cons (cons (list estado (car entradas)) siguiente)
            (pares-de-regla estado (cdr entradas) siguiente))))

; Los pares de la primera regla, delante de los del resto.
; firma: (lista-de (lista estado (lista-de entrada) estado)) -> (tabla-de (lista estado entrada) estado)
(define (tabla-expandida reglas)
  (if (null? reglas)
      '()
      (append (pares-de-regla (car (car reglas))
                              (car (cdr (car reglas)))
                              (car (cdr (cdr (car reglas)))))
              (tabla-expandida (cdr reglas)))))
;;; pruebas
(define (todos? cumple? lista)
  (or (null? lista)
      (and (cumple? (car lista)) (todos? cumple? (cdr lista)))))
(define (alguno? cumple? lista)
  (and (pair? lista)
       (or (cumple? (car lista)) (alguno? cumple? (cdr lista)))))
(define pauta-correcta
  '(((espera-a #\a) . espera-bcd)
    ((espera-bcd #\b) . espera-bcd)
    ((espera-bcd #\c) . espera-bcd)
    ((espera-bcd #\d) . terminado)))
(define (siguiente-correcto estado entrada)
  (valor-de (list estado entrada) pauta-correcta 0))
; Las cuatro versiones equivocadas.
(define (siguiente-sin-letra estado entrada)
  (let buscar ((t pauta-correcta))
    (cond ((null? t) 0)
          ((equal? (car (car (car t))) estado) (cdr (car t)))
          (else (buscar (cdr t))))))
(define (siguiente-sin-estado estado entrada)
  (let buscar ((t pauta-correcta))
    (cond ((null? t) 0)
          ((equal? (car (cdr (car (car t)))) entrada) (cdr (car t)))
          (else (buscar (cdr t))))))
(define (siguiente-sin-error estado entrada)
  (valor-de (list estado entrada) pauta-correcta estado))
(define (siguiente-con-assq estado entrada)
  (let ((par (assq (list estado entrada) pauta-correcta)))
    (if par (cdr par) 0)))
(define (acierta? siguiente caso)
  (equal? (siguiente (car caso) (car (cdr caso))) (car (cdr (cdr caso)))))
(define (descubre? siguiente)
  (alguno? (lambda (caso) (not (acierta? siguiente caso))) casos-de-estado-siguiente))
(probar "abbcd llega a terminado"
        (estado-final 'espera-a (string->list "abbcd") pauta)
        'terminado)
(probar "ab se queda esperando" (estado-final 'espera-a (string->list "ab") pauta) 'espera-bcd)
(probar "ax cae al error" (estado-final 'espera-a (string->list "ax") pauta) 0)
(probar "ad sigue la pauta" (sigue-la-pauta? "ad") #t)
(probar "acccbd sigue la pauta" (sigue-la-pauta? "acccbd") #t)
(probar "abc no termina con d" (sigue-la-pauta? "abc") #f)
(probar "bd no empieza con a" (sigue-la-pauta? "bd") #f)
(probar "abdd sigue después de terminar" (sigue-la-pauta? "abdd") #f)
(probar "la cadena vacía" (sigue-la-pauta? "") #f)
(probar "cada caso tiene el resultado correcto"
        (todos? (lambda (caso) (acierta? siguiente-correcto caso)) casos-de-estado-siguiente)
        #t)
(probar "los casos descubren la versión que no mira la letra"
        (descubre? siguiente-sin-letra)
        #t)
(probar "los casos descubren la versión que no mira el estado"
        (descubre? siguiente-sin-estado)
        #t)
(probar "los casos descubren la versión que no da 0"
        (descubre? siguiente-sin-error)
        #t)
(probar "los casos descubren la versión con assq"
        (descubre? siguiente-con-assq)
        #t)
(probar "la tabla de las reglas del patrón"
        (tabla-expandida reglas-de-la-pauta)
        '(((espera-a #\a) . espera-bcd)
          ((espera-bcd #\b) . espera-bcd)
          ((espera-bcd #\c) . espera-bcd)
          ((espera-bcd #\d) . terminado)))
(probar "sin reglas, la tabla vacía" (tabla-expandida '()) '())
(probar "una regla de tres letras"
        (tabla-expandida '((1 (x y z) 2)))
        '(((1 x) . 2) ((1 y) . 2) ((1 z) . 2)))
(probar "la tabla expandida funciona con estado-final"
        (estado-final 'espera-a (string->list "acbd") (tabla-expandida reglas-de-la-pauta))
        'terminado)
(probar "el interruptor en una sola regla por estado"
        (estado-final 'apagada '(pulsar soplar)
                      (tabla-expandida '((apagada (pulsar soplar) encendida)
                                         (encendida (pulsar soplar) apagada))))
        'apagada)
