; fuentes: ML-4.83
;;; propuesto
; imagen: la imagen del conjunto claves por la tabla, es decir, el
; conjunto de los valores que la tabla asigna a esas claves, cada uno una
; sola vez y en cualquier orden. Una clave que no está en la tabla no
; tiene valor, y no aporta nada a la imagen.
; sin-repetidos (3-8-01) ya está escrita.
; (imagen comisiones '(ana carla eva)) ; ⇒ (2)
; (imagen comisiones '(ana bruno dario)) ; ⇒ (2 1 3), en algún orden

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

; La comisión de cada alumno.
(define comisiones '((ana . 2) (bruno . 1) (carla . 2) (dario . 3)))

; firma: (tabla-de c v) (conjunto-de c) -> (conjunto-de v)
(define (imagen tabla claves)
  ...)
;;; solucion
; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

(define comisiones '((ana . 2) (bruno . 1) (carla . 2) (dario . 3)))

; valores: el valor de cada clave que está en la tabla, con repetidos.
; Las claves que no están se saltean.
; firma: (tabla-de c v) (lista-de c) -> (lista-de v)
(define (valores tabla claves)
  (cond ((null? claves) '())
        ((assoc (car claves) tabla)
         => (lambda (par) (cons (cdr par) (valores tabla (cdr claves)))))
        (else (valores tabla (cdr claves)))))

; firma: (tabla-de c v) (conjunto-de c) -> (conjunto-de v)
(define (imagen tabla claves)
  (sin-repetidos (valores tabla claves)))
;;; alternativa sobre-la-tabla
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l) (sin-repetidos (sin-todos (car l) (cdr l))))))

(define comisiones '((ana . 2) (bruno . 1) (carla . 2) (dario . 3)))

; La recursión va sobre la tabla: se queda el valor de cada par cuya
; clave pertenece al conjunto. Sirve si la tabla no tiene pares tapados.
; firma: (tabla-de c v) (conjunto-de c) -> (conjunto-de v)
(define (imagen tabla claves)
  (cond ((null? tabla) '())
        ((pertenece? (car (car tabla)) claves)
         (let ((resto (imagen (cdr tabla) claves)))
           (if (pertenece? (cdr (car tabla)) resto)
               resto
               (cons (cdr (car tabla)) resto))))
        (else (imagen (cdr tabla) claves))))
;;; pruebas
(probar "dos claves, un valor" (imagen comisiones '(ana carla)) '(2))
(probar "una clave que no está" (imagen comisiones '(ana carla eva)) '(2))
(probar "tres valores" (sort (imagen comisiones '(ana bruno dario)) <) '(1 2 3))
(probar "todas las claves" (sort (imagen comisiones '(dario carla bruno ana)) <) '(1 2 3))
(probar "sin repetidos" (length (imagen comisiones '(ana bruno carla dario))) 3)
(probar "el conjunto vacío" (imagen comisiones '()) '())
(probar "ninguna clave está" (imagen comisiones '(eva fabio)) '())
(probar "la tabla vacía" (imagen '() '(ana)) '())
(probar "valores que son símbolos"
        (imagen '((1 . impar) (2 . par) (3 . impar)) '(1 3))
        '(impar))
(probar "claves que son cadenas"
        (sort (imagen '(("Rosario" . 341) ("Parana" . 343) ("Funes" . 341))
                      '("Funes" "Parana"))
              <)
        '(341 343))
