; fuentes: UA-P03-E6, NAV-9.8, MIC-ej-largo, MIC-ej-resultados-compuestos
; Reducir a un par: dos resultados en un solo recorrido. El valor para la
; vacía es el par de los dos neutros, y cada elemento cambia un solo lado.

; Dos auxiliares suman x a un lado del par y dejan el otro como estaba.
; firma: numero (par-de numero numero) -> (par-de numero numero)
(define (sumado-a-la-izquierda x par)
  (cons (+ x (car par)) (cdr par)))

; firma: numero (par-de numero numero) -> (par-de numero numero)
(define (sumado-a-la-derecha x par)
  (cons (car par) (+ x (cdr par))))

; sumas-pares-e-impares: el par (suma de los pares . suma de los impares).
; firma: (lista-de numero) -> (par-de numero numero)
(define (sumas-pares-e-impares l)
  (cond ((null? l) (cons 0 0))
        ((even? (car l))
         (sumado-a-la-izquierda (car l) (sumas-pares-e-impares (cdr l))))
        (else
         (sumado-a-la-derecha (car l) (sumas-pares-e-impares (cdr l))))))

(sumas-pares-e-impares '(3 8 5 2 10))          ; ⇒ (20 . 8)
(sumas-pares-e-impares '(7))                   ; ⇒ (0 . 7)
(sumas-pares-e-impares '())                    ; ⇒ (0 . 0)
(car (sumas-pares-e-impares '(3 8 5 2 10)))    ; ⇒ 20

; Con let, el par del resto se nombra una vez y se desarma con car y cdr,
; sin auxiliares: es la manera de maximo-de-lista, de la sección 1.8.
; cantidades-pares-e-impares: el par (cuántos pares . cuántos impares).
; firma: (lista-de numero) -> (par-de numero numero)
(define (cantidades-pares-e-impares l)
  (if (null? l)
      (cons 0 0)
      (let ((del-resto (cantidades-pares-e-impares (cdr l))))
        (if (even? (car l))
            (cons (+ 1 (car del-resto)) (cdr del-resto))
            (cons (car del-resto) (+ 1 (cdr del-resto)))))))

(cantidades-pares-e-impares '(3 8 5 2 10))     ; ⇒ (3 . 2)
(cantidades-pares-e-impares '())               ; ⇒ (0 . 0)

; Las dos partes del par suman el largo de la lista.
(define numeros '(3 8 5 2 10 11 4))
(let ((par (cantidades-pares-e-impares numeros)))
  (= (+ (car par) (cdr par)) (length numeros))) ; ⇒ #t
