; fuentes: TYS-5.3-ej2, TYS-5.3-ej3, CS2500-S23-HW4-3b, DP-ej-dado, DP-1.3-1, DP-1.3-6
;;; propuesto
; Con (aleatorio semilla n), de la biblioteca del curso, que da el par
; (k . siguiente-semilla) con k entre 0 y n - 1. Cada función recibe la
; semilla y devuelve la nueva en el cdr de un par.
; tirada: la cara de un dado de caras caras (de 1 a caras) y la semilla
; que sigue.
; tiradas: n tiradas de un dado de caras caras, como lista, y la semilla
; que sigue.
; sumas-de-dos-dados: la suma de dos dados de seis caras, n veces, como
; lista, y la semilla que sigue.
; frecuencias-de-totales: de una lista de sumas de dos dados, cuántas veces
; aparece cada total, del 2 al 12: una lista de once números. apariciones,
; de la sección 3.4, ya está escrita.
; valores-en-rangos: un número entero al azar dentro de cada rango
; (menor mayor) de una lista, con los extremos incluidos, y la semilla que
; sigue.
; (tirada 6 2026) ; ⇒ (6 . 34067789)
; (car (tiradas 10 6 2026)) ; ⇒ (6 5 3 6 5 5 3 4 2 2)

; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: natural semilla -> (par-de natural semilla)
(define (tirada caras semilla)
  ...)

; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (tiradas n caras semilla)
  ...)

; firma: natural semilla -> (par-de (lista-de natural) semilla)
(define (sumas-de-dos-dados n semilla)
  ...)

; firma: (lista-de natural) -> (lista-de natural)
(define (frecuencias-de-totales sumas)
  ...)

; firma: (lista-de (lista entero entero)) semilla
;        -> (par-de (lista-de entero) semilla)
(define (valores-en-rangos rangos semilla)
  ...)
;;; solucion
; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: natural semilla -> (par-de natural semilla)
(define (tirada caras semilla)
  (let ((sorteo (aleatorio semilla caras)))
    (cons (+ 1 (car sorteo)) (cdr sorteo))))

; La semilla baja por las llamadas y la última sube con el resultado.
; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (tiradas n caras semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((primera (tirada caras semilla))
             (resto (tiradas (- n 1) caras (cdr primera))))
        (cons (cons (car primera) (car resto)) (cdr resto)))))

; firma: natural semilla -> (par-de (lista-de natural) semilla)
(define (sumas-de-dos-dados n semilla)
  (if (= n 0)
      (cons '() semilla)
      (let* ((primera (tirada 6 semilla))
             (segunda (tirada 6 (cdr primera)))
             (resto (sumas-de-dos-dados (- n 1) (cdr segunda))))
        (cons (cons (+ (car primera) (car segunda)) (car resto))
              (cdr resto)))))

; frecuencias-desde: las apariciones de cada total, de total a 12.
; firma: natural (lista-de natural) -> (lista-de natural)
(define (frecuencias-desde total sumas)
  (if (> total 12)
      '()
      (cons (apariciones total sumas)
            (frecuencias-desde (+ total 1) sumas))))

; firma: (lista-de natural) -> (lista-de natural)
(define (frecuencias-de-totales sumas)
  (frecuencias-desde 2 sumas))

; firma: (lista-de (lista entero entero)) semilla
;        -> (par-de (lista-de entero) semilla)
(define (valores-en-rangos rangos semilla)
  (if (null? rangos)
      (cons '() semilla)
      (let* ((menor (car (car rangos)))
             (mayor (car (cdr (car rangos))))
             (sorteo (aleatorio semilla (+ 1 (- mayor menor))))
             (resto (valores-en-rangos (cdr rangos) (cdr sorteo))))
        (cons (cons (+ menor (car sorteo)) (car resto)) (cdr resto)))))
;;; alternativa con-acumulador
; tiradas y sumas-de-dos-dados con proceso iterativo: la lista de
; resultados es un acumulador más, que sale al revés y se invierte al
; final. Las dos semillas, la que entra y la que sale, son la misma
; variable.
; firma: a (lista-de a) -> numero
(define (apariciones x l)
  (cond ((null? l) 0)
        ((equal? x (car l)) (+ 1 (apariciones x (cdr l))))
        (else (apariciones x (cdr l)))))

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (invertida-sobre l acumulada)
  (if (null? l)
      acumulada
      (invertida-sobre (cdr l) (cons (car l) acumulada))))

; firma: natural semilla -> (par-de natural semilla)
(define (tirada caras semilla)
  (let ((sorteo (aleatorio semilla caras)))
    (cons (+ 1 (car sorteo)) (cdr sorteo))))

; Invariante: hechas son las tiradas ya hechas, al revés, y semilla es la
; que dejó la última.
; firma: natural natural semilla (lista-de natural)
;        -> (par-de (lista-de natural) semilla)
(define (tiradas-sobre n caras semilla hechas)
  (if (= n 0)
      (cons (invertida-sobre hechas '()) semilla)
      (let ((una (tirada caras semilla)))
        (tiradas-sobre (- n 1) caras (cdr una) (cons (car una) hechas)))))

; firma: natural natural semilla -> (par-de (lista-de natural) semilla)
(define (tiradas n caras semilla)
  (tiradas-sobre n caras semilla '()))

; firma: natural semilla (lista-de natural)
;        -> (par-de (lista-de natural) semilla)
(define (sumas-sobre n semilla hechas)
  (if (= n 0)
      (cons (invertida-sobre hechas '()) semilla)
      (let* ((primera (tirada 6 semilla))
             (segunda (tirada 6 (cdr primera))))
        (sumas-sobre (- n 1)
                     (cdr segunda)
                     (cons (+ (car primera) (car segunda)) hechas)))))

; firma: natural semilla -> (par-de (lista-de natural) semilla)
(define (sumas-de-dos-dados n semilla)
  (sumas-sobre n semilla '()))

; firma: natural (lista-de natural) -> (lista-de natural)
(define (frecuencias-desde total sumas)
  (if (> total 12)
      '()
      (cons (apariciones total sumas)
            (frecuencias-desde (+ total 1) sumas))))

; firma: (lista-de natural) -> (lista-de natural)
(define (frecuencias-de-totales sumas)
  (frecuencias-desde 2 sumas))

; firma: (lista-de (lista entero entero)) semilla (lista-de entero)
;        -> (par-de (lista-de entero) semilla)
(define (valores-sobre rangos semilla hechos)
  (if (null? rangos)
      (cons (invertida-sobre hechos '()) semilla)
      (let* ((menor (car (car rangos)))
             (mayor (car (cdr (car rangos))))
             (sorteo (aleatorio semilla (+ 1 (- mayor menor)))))
        (valores-sobre (cdr rangos)
                       (cdr sorteo)
                       (cons (+ menor (car sorteo)) hechos)))))

; firma: (lista-de (lista entero entero)) semilla
;        -> (par-de (lista-de entero) semilla)
(define (valores-en-rangos rangos semilla)
  (valores-sobre rangos semilla '()))
;;; pruebas
(define (todos-entre? l menor mayor)
  (or (null? l)
      (and (<= menor (car l) mayor)
           (todos-entre? (cdr l) menor mayor))))
(define (suma l)
  (if (null? l) 0 (+ (car l) (suma (cdr l)))))
(probar "una tirada" (tirada 6 2026) '(6 . 34067789))
(probar "la misma semilla, la misma tirada" (tirada 6 2026) (tirada 6 2026))
(probar "diez tiradas" (car (tiradas 10 6 2026)) '(6 5 3 6 5 5 3 4 2 2))
(probar "un dado de doce caras" (car (tiradas 5 12 7)) '(9 9 7 2 1))
(probar "cero tiradas devuelven la semilla" (tiradas 0 6 99) '(() . 99))
(probar "las caras están entre 1 y 6"
        (todos-entre? (car (tiradas 200 6 31)) 1 6) #t)
(probar "la semilla sigue a la última tirada"
        (cdr (tiradas 2 6 2026)) (cdr (tirada 6 (cdr (tirada 6 2026)))))
(probar "sumas de dos dados" (car (sumas-de-dos-dados 8 2026)) '(11 9 10 7 4 11 7 10))
(probar "las sumas están entre 2 y 12"
        (todos-entre? (car (sumas-de-dos-dados 200 5)) 2 12) #t)
(probar "frecuencias de pocas sumas" (frecuencias-de-totales '(7 2 7 12 6))
        '(1 0 0 0 1 2 0 0 0 0 1))
(probar "frecuencias de 3600 sumas"
        (frecuencias-de-totales (car (sumas-de-dos-dados 3600 2026)))
        '(94 184 317 401 454 633 503 406 309 212 87))
(probar "las frecuencias suman n"
        (suma (frecuencias-de-totales (car (sumas-de-dos-dados 500 8)))) 500)
(probar "valores en rangos"
        (car (valores-en-rangos '((0 10) (-5 5) (100 200)) 2026)) '(8 -5 198))
(probar "un rango de un solo valor"
        (car (valores-en-rangos '((4 4) (4 4)) 13)) '(4 4))
