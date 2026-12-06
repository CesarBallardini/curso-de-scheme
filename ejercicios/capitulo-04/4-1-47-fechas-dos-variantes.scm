; fuentes: DP-3.1-5, DP-3.1-6, DP-3.1-7, DP-3.1-8, DP-3.1-9, DP-3.1-10, DP-3.1-11, DP-3.1-12, DP-3.1-13, DP-3.3-1
;;; propuesto
; Una fecha tiene tres variantes:
; - larga, con el mes como símbolo: (fecha-larga 25 mayo 1810);
; - corta, con el mes como número: (fecha-corta 25 5 1810);
; - desconocida: (fecha-desconocida), para cuando no se sabe cuál es.
; El año se llama periodo en el código: la eñe no puede ir en un nombre.
; Ya están escritos los constructores, los predicados, los selectores de
; la fecha corta, la lista de los meses, nombre-de-mes y numero-de-mes.
; Escribir:
; - los selectores de la fecha larga: fecha-larga-dia, fecha-larga-mes y
;   fecha-larga-periodo;
; - fecha-larga-de: la misma fecha en la variante larga, sea cual sea la
;   variante que recibe (una desconocida sigue desconocida);
; - fecha-corta-de: lo mismo, en la variante corta;
; - fecha-de-lista-mda: la fecha corta de una lista (mes dia periodo),
;   el orden de mes, día y año, o la desconocida si el mes no va de 1 a
;   12 o el día no va de 1 a 31;
; - lista-mda: la lista (mes dia periodo) de una fecha conocida, con el
;   mes como número.
; (fecha-larga-de (crea-fecha-corta 9 7 1816)) ; ⇒ (fecha-larga 9 julio 1816)
; (fecha-de-lista-mda '(7 9 1816)) ; ⇒ (fecha-corta 9 7 1816)
; (lista-mda (crea-fecha-larga 25 'mayo 1810)) ; ⇒ (5 25 1810)

; firma: numero simbolo numero -> fecha
(define (crea-fecha-larga dia mes periodo)
  (list 'fecha-larga dia mes periodo))

; firma: numero numero numero -> fecha
(define (crea-fecha-corta dia mes periodo)
  (list 'fecha-corta dia mes periodo))

; firma: fecha
(define fecha-desconocida (list 'fecha-desconocida))

; firma: fecha -> booleano
(define (fecha-larga? f)
  (eq? (car f) 'fecha-larga))

; firma: fecha -> booleano
(define (fecha-corta? f)
  (eq? (car f) 'fecha-corta))

; firma: fecha -> booleano
(define (fecha-desconocida? f)
  (eq? (car f) 'fecha-desconocida))

; firma: fecha -> numero
(define (fecha-corta-dia f)
  (cadr f))

; firma: fecha -> numero
(define (fecha-corta-mes f)
  (caddr f))

; firma: fecha -> numero
(define (fecha-corta-periodo f)
  (cadddr f))

(define meses
  '(enero febrero marzo abril mayo junio julio
    agosto septiembre octubre noviembre diciembre))

; nombre-de-mes: el símbolo del mes n, de 1 a 12.
; firma: numero -> simbolo
(define (nombre-de-mes n)
  (list-ref meses (- n 1)))

; numero-de-mes: el número del mes de nombre s, de 1 a 12.
; firma: simbolo -> numero
(define (numero-de-mes s)
  (let buscar ((resto meses) (n 1))
    (if (eq? (car resto) s)
        n
        (buscar (cdr resto) (+ n 1)))))

; firma: fecha -> numero
(define (fecha-larga-dia f)
  ...)

; firma: fecha -> simbolo
(define (fecha-larga-mes f)
  ...)

; firma: fecha -> numero
(define (fecha-larga-periodo f)
  ...)

; firma: fecha -> fecha
(define (fecha-larga-de f)
  ...)

; firma: fecha -> fecha
(define (fecha-corta-de f)
  ...)

; firma: (lista-de numero) -> fecha
(define (fecha-de-lista-mda l)
  ...)

; firma: fecha -> (lista-de numero)
(define (lista-mda f)
  ...)
;;; solucion
; firma: numero simbolo numero -> fecha
(define (crea-fecha-larga dia mes periodo)
  (list 'fecha-larga dia mes periodo))

; firma: numero numero numero -> fecha
(define (crea-fecha-corta dia mes periodo)
  (list 'fecha-corta dia mes periodo))

; firma: fecha
(define fecha-desconocida (list 'fecha-desconocida))

; firma: fecha -> booleano
(define (fecha-larga? f)
  (eq? (car f) 'fecha-larga))

; firma: fecha -> booleano
(define (fecha-corta? f)
  (eq? (car f) 'fecha-corta))

; firma: fecha -> booleano
(define (fecha-desconocida? f)
  (eq? (car f) 'fecha-desconocida))

; firma: fecha -> numero
(define (fecha-corta-dia f)
  (cadr f))

; firma: fecha -> numero
(define (fecha-corta-mes f)
  (caddr f))

; firma: fecha -> numero
(define (fecha-corta-periodo f)
  (cadddr f))

(define meses
  '(enero febrero marzo abril mayo junio julio
    agosto septiembre octubre noviembre diciembre))

; firma: numero -> simbolo
(define (nombre-de-mes n)
  (list-ref meses (- n 1)))

; firma: simbolo -> numero
(define (numero-de-mes s)
  (let buscar ((resto meses) (n 1))
    (if (eq? (car resto) s)
        n
        (buscar (cdr resto) (+ n 1)))))

; Los campos de la fecha larga están en el mismo lugar que los de la
; corta; cada variante tiene igual sus propios selectores.
; firma: fecha -> numero
(define (fecha-larga-dia f)
  (cadr f))

; firma: fecha -> simbolo
(define (fecha-larga-mes f)
  (caddr f))

; firma: fecha -> numero
(define (fecha-larga-periodo f)
  (cadddr f))

; Una cláusula por variante: la larga queda como está, la corta se
; convierte, la desconocida sigue desconocida.
; firma: fecha -> fecha
(define (fecha-larga-de f)
  (cond ((fecha-larga? f) f)
        ((fecha-corta? f)
         (crea-fecha-larga (fecha-corta-dia f)
                           (nombre-de-mes (fecha-corta-mes f))
                           (fecha-corta-periodo f)))
        (else fecha-desconocida)))

; firma: fecha -> fecha
(define (fecha-corta-de f)
  (cond ((fecha-corta? f) f)
        ((fecha-larga? f)
         (crea-fecha-corta (fecha-larga-dia f)
                           (numero-de-mes (fecha-larga-mes f))
                           (fecha-larga-periodo f)))
        (else fecha-desconocida)))

; La lista llega en el orden mes, día, año: el día es el segundo.
; firma: (lista-de numero) -> fecha
(define (fecha-de-lista-mda l)
  (let ((mes (car l))
        (dia (cadr l))
        (periodo (caddr l)))
    (if (and (<= 1 mes 12) (<= 1 dia 31))
        (crea-fecha-corta dia mes periodo)
        fecha-desconocida)))

; La fecha se pasa primero a la variante corta, y se leen sus campos en
; el otro orden.
; firma: fecha -> (lista-de numero)
(define (lista-mda f)
  (let ((corta (fecha-corta-de f)))
    (list (fecha-corta-mes corta)
          (fecha-corta-dia corta)
          (fecha-corta-periodo corta))))
;;; alternativa por-variante
; firma: numero simbolo numero -> fecha
(define (crea-fecha-larga dia mes periodo)
  (list 'fecha-larga dia mes periodo))

; firma: numero numero numero -> fecha
(define (crea-fecha-corta dia mes periodo)
  (list 'fecha-corta dia mes periodo))

; firma: fecha
(define fecha-desconocida (list 'fecha-desconocida))

; firma: fecha -> booleano
(define (fecha-larga? f)
  (eq? (car f) 'fecha-larga))

; firma: fecha -> booleano
(define (fecha-corta? f)
  (eq? (car f) 'fecha-corta))

; firma: fecha -> booleano
(define (fecha-desconocida? f)
  (eq? (car f) 'fecha-desconocida))

; firma: fecha -> numero
(define (fecha-corta-dia f)
  (cadr f))

; firma: fecha -> numero
(define (fecha-corta-mes f)
  (caddr f))

; firma: fecha -> numero
(define (fecha-corta-periodo f)
  (cadddr f))

(define meses
  '(enero febrero marzo abril mayo junio julio
    agosto septiembre octubre noviembre diciembre))

; firma: numero -> simbolo
(define (nombre-de-mes n)
  (list-ref meses (- n 1)))

; firma: simbolo -> numero
(define (numero-de-mes s)
  (let buscar ((resto meses) (n 1))
    (if (eq? (car resto) s)
        n
        (buscar (cdr resto) (+ n 1)))))

; Los campos de la fecha larga están en el mismo lugar que los de la
; corta; cada variante tiene igual sus propios selectores.
; firma: fecha -> numero
(define (fecha-larga-dia f)
  (cadr f))

; firma: fecha -> simbolo
(define (fecha-larga-mes f)
  (caddr f))

; firma: fecha -> numero
(define (fecha-larga-periodo f)
  (cadddr f))

; Una cláusula por variante: la larga queda como está, la corta se
; convierte, la desconocida sigue desconocida.
; firma: fecha -> fecha
(define (fecha-larga-de f)
  (cond ((fecha-larga? f) f)
        ((fecha-corta? f)
         (crea-fecha-larga (fecha-corta-dia f)
                           (nombre-de-mes (fecha-corta-mes f))
                           (fecha-corta-periodo f)))
        (else fecha-desconocida)))

; firma: fecha -> fecha
(define (fecha-corta-de f)
  (cond ((fecha-corta? f) f)
        ((fecha-larga? f)
         (crea-fecha-corta (fecha-larga-dia f)
                           (numero-de-mes (fecha-larga-mes f))
                           (fecha-larga-periodo f)))
        (else fecha-desconocida)))

; La lista llega en el orden mes, día, año: el día es el segundo.
; firma: (lista-de numero) -> fecha
(define (fecha-de-lista-mda l)
  (let ((mes (car l))
        (dia (cadr l))
        (periodo (caddr l)))
    (if (and (<= 1 mes 12) (<= 1 dia 31))
        (crea-fecha-corta dia mes periodo)
        fecha-desconocida)))

; Una cláusula por variante, sin pasar antes por la variante corta.
; firma: fecha -> (lista-de numero)
(define (lista-mda f)
  (if (fecha-corta? f)
      (list (fecha-corta-mes f) (fecha-corta-dia f) (fecha-corta-periodo f))
      (list (numero-de-mes (fecha-larga-mes f))
            (fecha-larga-dia f)
            (fecha-larga-periodo f))))
;;; pruebas
(define revolucion (crea-fecha-larga 25 'mayo 1810))
(define independencia (crea-fecha-corta 9 7 1816))

(probar "el día de una fecha larga" (fecha-larga-dia revolucion) 25)
(probar "el mes de una fecha larga" (fecha-larga-mes revolucion) 'mayo)
(probar "el año de una fecha larga" (fecha-larga-periodo revolucion) 1810)
(probar "de corta a larga" (fecha-larga-de independencia) (crea-fecha-larga 9 'julio 1816))
(probar "de larga a larga" (fecha-larga-de revolucion) revolucion)
(probar "de larga a corta" (fecha-corta-de revolucion) (crea-fecha-corta 25 5 1810))
(probar "de corta a corta" (fecha-corta-de independencia) independencia)
(probar "diciembre" (fecha-corta-de (crea-fecha-larga 31 'diciembre 1999)) (crea-fecha-corta 31 12 1999))
(probar "enero" (fecha-larga-de (crea-fecha-corta 1 1 2000)) (crea-fecha-larga 1 'enero 2000))
(probar "una desconocida a larga" (fecha-desconocida? (fecha-larga-de fecha-desconocida)) #t)
(probar "una desconocida a corta" (fecha-desconocida? (fecha-corta-de fecha-desconocida)) #t)
(probar "ida y vuelta" (fecha-corta-de (fecha-larga-de independencia)) independencia)
(probar "la original no cambia"
        (list (fecha-larga-de independencia) independencia)
        (list (crea-fecha-larga 9 'julio 1816) (crea-fecha-corta 9 7 1816)))
(probar "de una lista mes-día-año" (fecha-de-lista-mda '(7 9 1816)) independencia)
(probar "un mes que no existe" (fecha-desconocida? (fecha-de-lista-mda '(13 9 1816))) #t)
(probar "un día que no existe" (fecha-desconocida? (fecha-de-lista-mda '(7 0 1816))) #t)
(probar "el último día posible" (fecha-de-lista-mda '(12 31 2025)) (crea-fecha-corta 31 12 2025))
(probar "a una lista mes-día-año desde una larga" (lista-mda revolucion) '(5 25 1810))
(probar "a una lista mes-día-año desde una corta" (lista-mda independencia) '(7 9 1816))
(probar "de lista a fecha y de vuelta" (lista-mda (fecha-de-lista-mda '(2 29 2024))) '(2 29 2024))
