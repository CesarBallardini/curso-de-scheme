; fuentes: FRBA-G4-L4
;;; propuesto
; Una tabla asocia cada franja horaria con la lista de las duraciones, en
; minutos, de las llamadas hechas en ella. El par (matutina . (5 12 3))
; se escribe (matutina 5 12 3).
; franja-con-mayor-duracion: la franja en la que se habló más minutos.
; franja-con-mayor-cantidad: la franja en la que se hicieron más
; llamadas.
; Si dos franjas empatan, la primera de la tabla. La tabla no es vacía.
; (franja-con-mayor-duracion llamadas) ; ⇒ vespertina
; (franja-con-mayor-cantidad llamadas) ; ⇒ matutina

(define llamadas
  '((madrugada 2)
    (matutina 5 12 3 8 1)
    (vespertina 25 9)
    (nocturna 6 6 6 6)))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-duracion tabla)
  ...)

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-cantidad tabla)
  ...)
;;; solucion
(define llamadas
  '((madrugada 2)
    (matutina 5 12 3 8 1)
    (vespertina 25 9)
    (nocturna 6 6 6 6)))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; minutos-por-franja: la tabla franja-minutos hablados. El molde
; «transformar»: cada par cambia su lista por la suma.
; firma: (tabla-de simbolo (lista-de natural)) -> (tabla-de simbolo natural)
(define (minutos-por-franja tabla)
  (if (null? tabla)
      '()
      (cons (cons (car (car tabla)) (suma (cdr (car tabla))))
            (minutos-por-franja (cdr tabla)))))

; cantidad-por-franja: la tabla franja-cantidad de llamadas.
; firma: (tabla-de simbolo (lista-de natural)) -> (tabla-de simbolo natural)
(define (cantidad-por-franja tabla)
  (if (null? tabla)
      '()
      (cons (cons (car (car tabla)) (length (cdr (car tabla))))
            (cantidad-por-franja (cdr tabla)))))

; mayor-desde: el par de mayor valor entre mejor y los de la tabla.
; Invariante: mejor es el par de mayor valor de los ya recorridos; con
; un empate, el primero, porque solo se cambia por uno mayor.
; firma: (tabla-de c numero) (par-de c numero) -> (par-de c numero)
(define (mayor-desde tabla mejor)
  (cond ((null? tabla) mejor)
        ((> (cdr (car tabla)) (cdr mejor)) (mayor-desde (cdr tabla) (car tabla)))
        (else (mayor-desde (cdr tabla) mejor))))

; clave-de-mayor-valor: la clave del par de mayor valor.
; firma: (tabla-no-vacia-de c numero) -> c
(define (clave-de-mayor-valor tabla)
  (car (mayor-desde (cdr tabla) (car tabla))))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-duracion tabla)
  (clave-de-mayor-valor (minutos-por-franja tabla)))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-cantidad tabla)
  (clave-de-mayor-valor (cantidad-por-franja tabla)))
;;; alternativa con-la-medida-como-argumento
(define llamadas
  '((madrugada 2)
    (matutina 5 12 3 8 1)
    (vespertina 25 9)
    (nocturna 6 6 6 6)))

; firma: (lista-de numero) -> numero
(define (suma l)
  (if (null? l)
      0
      (+ (car l) (suma (cdr l)))))

; franja-con-mayor-desde: la franja de mayor medida entre la de mejor y
; las de la tabla. mejor es un par (franja . medida). medida es una
; función de la lista de duraciones: suma o length.
; firma: (tabla-de simbolo (lista-de natural)) (par-de simbolo natural) ((lista-de natural) -> natural) -> simbolo
(define (franja-con-mayor-desde tabla mejor medida)
  (cond ((null? tabla) (car mejor))
        ((> (medida (cdr (car tabla))) (cdr mejor))
         (franja-con-mayor-desde (cdr tabla)
                                 (cons (car (car tabla)) (medida (cdr (car tabla))))
                                 medida))
        (else (franja-con-mayor-desde (cdr tabla) mejor medida))))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) ((lista-de natural) -> natural) -> simbolo
(define (franja-con-mayor tabla medida)
  (franja-con-mayor-desde (cdr tabla)
                          (cons (car (car tabla)) (medida (cdr (car tabla))))
                          medida))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-duracion tabla)
  (franja-con-mayor tabla suma))

; firma: (tabla-no-vacia-de simbolo (lista-de natural)) -> simbolo
(define (franja-con-mayor-cantidad tabla)
  (franja-con-mayor tabla length))
;;; pruebas
(probar "más minutos" (franja-con-mayor-duracion llamadas) 'vespertina)
(probar "más llamadas" (franja-con-mayor-cantidad llamadas) 'matutina)
(probar "empate en minutos: la primera"
        (franja-con-mayor-duracion '((tarde 10 5) (noche 15)))
        'tarde)
(probar "empate en llamadas: la primera"
        (franja-con-mayor-cantidad '((tarde 1 1) (noche 30 2)))
        'tarde)
(probar "la última gana"
        (franja-con-mayor-duracion '((tarde 1) (noche 2) (madrugada 40)))
        'madrugada)
(probar "una franja sin llamadas"
        (franja-con-mayor-cantidad '((madrugada) (tarde 3)))
        'tarde)
(probar "una sola franja" (franja-con-mayor-duracion '((noche 4 4))) 'noche)
(probar "muchas cortas contra una larga"
        (list (franja-con-mayor-duracion '((tarde 1 1 1 1) (noche 50)))
              (franja-con-mayor-cantidad '((tarde 1 1 1 1) (noche 50))))
        '(noche tarde))
