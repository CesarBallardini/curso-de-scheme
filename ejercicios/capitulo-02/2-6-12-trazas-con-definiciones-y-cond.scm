; fuentes: HtDP2e-ej-122, HtDP2e-ej-48, HtDP2e-ej-49, HtDP2e-ej-124
;;; propuesto
; El puntaje de un examen de opción múltiple: 4 por acierto, -1 por error.
(define (puntaje aciertos errores)
  (- (* 4 aciertos) errores))

; El premio según los puntos de un juego.
(define (premio puntos)
  (cond ((< puntos 10) 'bronce)
        ((< puntos 20) 'plata)
        (else 'oro)))

(define altura 120)

; Las trazas, como listas citadas, con los operandos de izquierda a
; derecha. Un paso por regla; el nombre de un procedimiento y su
; aplicación van en un solo paso, y cada aparición de altura se
; reemplaza cuando se la evalúa. Los símbolos del final van citados.
(define traza-a
  '((+ (puntaje 5 2) (puntaje 2 5))
    ...))
(define traza-b
  '((puntaje (puntaje 3 1) 4)
    ...))
(define traza-c
  '((premio (+ 8 7))
    ...))
(define traza-d
  '((- 300 (cond ((> altura 300) 0) (else altura)))
    ...))
;;; solucion
(define (puntaje aciertos errores)
  (- (* 4 aciertos) errores))
(define (premio puntos)
  (cond ((< puntos 10) 'bronce)
        ((< puntos 20) 'plata)
        (else 'oro)))
(define altura 120)

(define traza-a
  '((+ (puntaje 5 2) (puntaje 2 5))
    (+ (- (* 4 5) 2) (puntaje 2 5))
    (+ (- 20 2) (puntaje 2 5))
    (+ 18 (puntaje 2 5))
    (+ 18 (- (* 4 2) 5))
    (+ 18 (- 8 5))
    (+ 18 3)
    21))
(define traza-b
  '((puntaje (puntaje 3 1) 4)
    (puntaje (- (* 4 3) 1) 4)
    (puntaje (- 12 1) 4)
    (puntaje 11 4)
    (- (* 4 11) 4)
    (- 44 4)
    40))
(define traza-c
  '((premio (+ 8 7))
    (premio 15)
    (cond ((< 15 10) 'bronce) ((< 15 20) 'plata) (else 'oro))
    (cond (#f 'bronce) ((< 15 20) 'plata) (else 'oro))
    (cond ((< 15 20) 'plata) (else 'oro))
    (cond (#t 'plata) (else 'oro))
    'plata))
(define traza-d
  '((- 300 (cond ((> altura 300) 0) (else altura)))
    (- 300 (cond ((> 120 300) 0) (else altura)))
    (- 300 (cond (#f 0) (else altura)))
    (- 300 (cond (else altura)))
    (- 300 altura)
    (- 300 120)
    180))
;;; pruebas
(probar "A termina en 21" (list-ref traza-a (- (length traza-a) 1)) 21)
(probar "A desarrolla (puntaje 5 2) con 5 y 2"
        (and (member '(+ (- (* 4 5) 2) (puntaje 2 5)) traza-a) #t)
        #t)
(probar "A pasa por (+ 18 3)" (and (member '(+ 18 3) traza-a) #t) #t)
(probar "B termina en 40" (list-ref traza-b (- (length traza-b) 1)) 40)
(probar "B calcula primero el operando: (puntaje 11 4)"
        (and (member '(puntaje 11 4) traza-b) #t)
        #t)
(probar "B pasa por (- (* 4 11) 4)" (and (member '(- (* 4 11) 4) traza-b) #t) #t)
(probar "C termina en 'plata" (list-ref traza-c (- (length traza-c) 1)) ''plata)
(probar "C aplica premio a 15, no a (+ 8 7)"
        (and (member '(cond ((< 15 10) 'bronce) ((< 15 20) 'plata) (else 'oro)) traza-c) #t)
        #t)
(probar "C tacha la primera cláusula"
        (and (member '(cond ((< 15 20) 'plata) (else 'oro)) traza-c) #t)
        #t)
(probar "D termina en 180" (list-ref traza-d (- (length traza-d) 1)) 180)
(probar "D pasa por (- 300 120)" (and (member '(- 300 120) traza-d) #t) #t)
(probar "D no reemplaza la altura del else antes de tiempo"
        (and (member '(- 300 (cond ((> 120 300) 0) (else 120))) traza-d) #t)
        #f)
;;; predecir
; Una sesión de definiciones, fila por fila. Predecir el valor de cada
; nombre, o error.
(define precio 300)
(define impuesto (* 21/100 precio))
impuesto                                       ; ⇒ 63
; El define evalúa (* 21/100 300) una sola vez, y guarda 63.
(define total (+ precio impuesto))
total                                          ; ⇒ 363
; precio e impuesto ya tienen valor cuando se evalúa este define.
(define helada (celsius 23))                   ; ⇒ error
; celsius todavía no está definida: la regla 2 no tiene valor para ella, y el define falla. helada queda sin definir.
(define (celsius f)
  (* 5/9 (- f 32)))
(celsius 23)                                   ; ⇒ -5
; Ahora sí: 5/9 por -9.
helada                                         ; ⇒ error
; Definir celsius después no arregla el define que ya falló: helada nunca recibió un valor.
(define helada (celsius 23))
helada                                         ; ⇒ -5
; Escrito otra vez, después de celsius, el define funciona.
