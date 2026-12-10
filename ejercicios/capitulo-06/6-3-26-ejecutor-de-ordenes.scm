; fuentes: ML-7.78, ML-7.79
;;; propuesto
; Una agenda de teléfonos es una tabla de la sección 3.9: pares
; (nombre . numero), con un símbolo y una cadena. Una orden es una lista:
; (buscar nombre), (definir nombre numero) o (borrar nombre).
; resultado-de-orden, tal como está, responde a una orden y da la agenda
; que queda, en un par (respuesta . agenda), sin revisar nada.
; A. Cambiar resultado-de-orden para que buscar un nombre que no está
;    responda (error no-esta nombre), y borrarlo responda
;    (aviso no-estaba nombre), con la agenda igual. Y que la orden
;    (orden-ilegal entrada) responda (error orden-ilegal entrada).
; B. orden-leida: la entrada misma, si es una orden de las tres formas
;    (un nombre es un símbolo; un número, una cadena), o
;    (orden-ilegal entrada), si no.
;    (orden-leida '(borrar ana))   ; ⇒ (borrar ana)
;    (orden-leida '(borrar))       ; ⇒ (orden-ilegal (borrar))
; C. respuestas: el flujo de las respuestas a un flujo de entradas,
;    leídas con orden-leida, empezando con la agenda dada. Cada orden
;    trabaja con la agenda que dejó la anterior.
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

; valor-de, sin-clave y sobrescrita, de la sección 3.9.
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; firma: (lista-de s-expresion) (tabla-de simbolo cadena) -> (par-de s-expresion (tabla-de simbolo cadena))
(define (resultado-de-orden orden agenda)
  (cond ((eq? (car orden) 'buscar)
         (cons (valor-de (car (cdr orden)) agenda #f) agenda))
        ((eq? (car orden) 'definir)
         (cons 'hecho (sobrescrita (car (cdr orden)) (car (cdr (cdr orden))) agenda)))
        (else
         (cons 'hecho (sin-clave (car (cdr orden)) agenda)))))

; firma: s-expresion -> (lista-de s-expresion)
(define (orden-leida entrada)
  ...)

; firma: (flujo-de s-expresion) (tabla-de simbolo cadena) -> (flujo-de s-expresion)
(define (respuestas entradas agenda)
  ...)
;;; solucion
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; Cada orden mira la agenda antes de responder. Como los números son
; cadenas, valor-de con #f por omisión distingue un nombre que no está.
(define (resultado-de-orden orden agenda)
  (cond ((eq? (car orden) 'orden-ilegal)
         (cons (list 'error 'orden-ilegal (car (cdr orden))) agenda))
        ((eq? (car orden) 'buscar)
         (let ((numero (valor-de (car (cdr orden)) agenda #f)))
           (cons (if numero
                     numero
                     (list 'error 'no-esta (car (cdr orden))))
                 agenda)))
        ((eq? (car orden) 'definir)
         (cons 'hecho (sobrescrita (car (cdr orden)) (car (cdr (cdr orden))) agenda)))
        ((valor-de (car (cdr orden)) agenda #f)
         (cons 'hecho (sin-clave (car (cdr orden)) agenda)))
        (else
         (cons (list 'aviso 'no-estaba (car (cdr orden))) agenda))))

; Una entrada es una orden si es una lista de la forma justa: el verbo,
; un símbolo y, en definir, una cadena.
(define (orden-leida entrada)
  (if (and (list? entrada)
           (or (and (= (length entrada) 2)
                    (memq (car entrada) '(buscar borrar))
                    (symbol? (car (cdr entrada))))
               (and (= (length entrada) 3)
                    (eq? (car entrada) 'definir)
                    (symbol? (car (cdr entrada)))
                    (string? (car (cdr (cdr entrada)))))))
      entrada
      (list 'orden-ilegal entrada)))

; La primera respuesta sale de la primera entrada y la agenda dada; las
; demás, prometidas, con la agenda que deja la primera.
(define (respuestas entradas agenda)
  (let ((resultado (resultado-de-orden (orden-leida (cabeza entradas)) agenda)))
    (cons (car resultado)
          (delay (respuestas (cola entradas) (cdr resultado))))))
;;; alternativa ecuacion-sin-tiempo
(define (cabeza s)
  (car s))

(define (cola s)
  (force (cdr s)))

(define (primeros n s)
  (if (= n 0)
      '()
      (cons (cabeza s) (primeros (- n 1) (cola s)))))

(define (elemento s n)
  (if (= n 0)
      (cabeza s)
      (elemento (cola s) (- n 1))))

(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

; mapa-flujo, del ejemplo 6-3-flujos, y combinar-flujos, del ejercicio
; 6-3-06.
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

(define (combinar-flujos f a b)
  (cons (f (cabeza a) (cabeza b))
        (delay (combinar-flujos f (cola a) (cola b)))))

; La misma solución, con case en lugar de las comparaciones con eq?.
(define (resultado-de-orden orden agenda)
  (let ((nombre (car (cdr orden))))
    (case (car orden)
      ((orden-ilegal)
       (cons (list 'error 'orden-ilegal nombre) agenda))
      ((buscar)
       (cons (or (valor-de nombre agenda #f) (list 'error 'no-esta nombre))
             agenda))
      ((definir)
       (cons 'hecho (sobrescrita nombre (car (cdr (cdr orden))) agenda)))
      (else
       (if (valor-de nombre agenda #f)
           (cons 'hecho (sin-clave nombre agenda))
           (cons (list 'aviso 'no-estaba nombre) agenda))))))

; Una orden con su verbo y cuántos datos lleva, comparada con una forma
; de la tabla.
(define (orden-leida entrada)
  (let ((formas (list (list 'buscar symbol?)
                      (list 'borrar symbol?)
                      (list 'definir symbol? string?))))
    (if (and (list? entrada)
             (not (null? entrada))
             (let ((forma (assq (car entrada) formas)))
               (and forma
                    (= (length forma) (length entrada))
                    (let todos ((pruebas (cdr forma)) (datos (cdr entrada)))
                      (or (null? pruebas)
                          (and ((car pruebas) (car datos))
                               (todos (cdr pruebas) (cdr datos))))))))
        entrada
        (list 'orden-ilegal entrada))))

; La ecuación de MacLennan: los resultados salen de combinar cada orden
; con la agenda anterior, y las agendas anteriores son la dada seguida
; de las que dejan los resultados. El flujo de agendas está definido a
; partir de los resultados, y los resultados a partir de él.
(define (respuestas entradas agenda)
  (letrec ((resultados
            (combinar-flujos resultado-de-orden
                             (mapa-flujo orden-leida entradas)
                             (cons agenda (delay (mapa-flujo cdr resultados))))))
    (mapa-flujo car resultados)))
;;; pruebas
(probar "A: buscar un nombre que está"
        (resultado-de-orden '(buscar ana) '((ana . "4555-1234")))
        '("4555-1234" (ana . "4555-1234")))
(probar "A: buscar un nombre que no está"
        (resultado-de-orden '(buscar beto) '((ana . "4555-1234")))
        '((error no-esta beto) (ana . "4555-1234")))
(probar "A: borrar un nombre que está"
        (resultado-de-orden '(borrar ana) '((ana . "4555-1234") (carla . "4777-0000")))
        '(hecho (carla . "4777-0000")))
(probar "A: borrar un nombre que no está"
        (resultado-de-orden '(borrar beto) '((ana . "4555-1234")))
        '((aviso no-estaba beto) (ana . "4555-1234")))
(probar "A: definir reemplaza el número"
        (resultado-de-orden '(definir ana "4000-0001") '((ana . "4555-1234")))
        '(hecho (ana . "4000-0001")))
(probar "A: una orden ilegal"
        (resultado-de-orden '(orden-ilegal (saltar 3)) '((ana . "4555-1234")))
        '((error orden-ilegal (saltar 3)) (ana . "4555-1234")))
(probar "B: las tres formas legales"
        (map orden-leida '((buscar ana) (definir ana "4000-0001") (borrar ana)))
        '((buscar ana) (definir ana "4000-0001") (borrar ana)))
(probar "B: un verbo que no existe y una orden incompleta"
        (map orden-leida '((saltar 3) (buscar)))
        '((orden-ilegal (saltar 3)) (orden-ilegal (buscar))))
(probar "B: un número que no es cadena, y una entrada que no es lista"
        (map orden-leida '((definir ana 4555) hola ()))
        '((orden-ilegal (definir ana 4555)) (orden-ilegal hola) (orden-ilegal ())))
(probar "C: cada orden trabaja con la agenda que dejó la anterior"
        (primeros 5 (respuestas (cons '(definir ana "4555-1234")
                                      (delay (cons '(buscar ana)
                                                   (delay (cons '(borrar ana)
                                                                (delay (letrec ((sin-fin (cons '(buscar ana) (delay sin-fin))))
                                                                         sin-fin)))))))
                                '()))
        '(hecho "4555-1234" hecho (error no-esta ana) (error no-esta ana)))
(probar "C: una entrada ilegal no cambia la agenda"
        (primeros 3 (respuestas (cons 'hola
                                      (delay (letrec ((sin-fin (cons '(buscar carla) (delay sin-fin))))
                                               sin-fin)))
                                '((carla . "4777-0000"))))
        '((error orden-ilegal hola) "4777-0000" "4777-0000"))
(probar "C: no lee las entradas que nadie pide"
        (elemento (respuestas (cons '(definir beto "4111-2222")
                                    (delay (cons '(buscar beto) (delay (/ 1 0)))))
                              '())
                  1)
        "4111-2222")
