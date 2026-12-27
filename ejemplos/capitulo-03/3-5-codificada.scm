; fuentes: L99-P10
; codificada: la codificación por corridas de l. Cada tramo de elementos
; iguales consecutivos se escribe como (cantidad elemento).
; Se arma con piezas ya escritas: empaquetada agrupa los tramos, y cada
; paquete se transforma en su lista (cantidad elemento).

; firma: (lista-de a) -> numero
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

; firma: (lista-de a) -> (lista-de (lista-no-vacia-de a))
(define (empaquetada l)
  (if (null? l)
      '()
      (let ((del-resto (empaquetada (cdr l))))
        (cond ((null? del-resto) (list (list (car l))))
              ((equal? (car l) (car (car del-resto)))
               (cons (cons (car l) (car del-resto)) (cdr del-resto)))
              (else (cons (list (car l)) del-resto))))))

; corridas-contadas: cada paquete convertido en (cantidad elemento). Es el
; molde «transformar».
; firma: (lista-de (lista-no-vacia-de a)) -> (lista-de corrida)
(define (corridas-contadas paquetes)
  (if (null? paquetes)
      '()
      (cons (list (largo (car paquetes)) (car (car paquetes)))
            (corridas-contadas (cdr paquetes)))))

; firma: (lista-de a) -> (lista-de corrida)
(define (codificada l)
  (corridas-contadas (empaquetada l)))

(codificada '(a a b c c c))                    ; ⇒ ((2 a) (1 b) (3 c))
(codificada '(x x x x x y))                    ; ⇒ ((5 x) (1 y))
(codificada '())                               ; ⇒ ()
(codificada (string->list "aabccc"))           ; ⇒ ((2 #\a) (1 #\b) (3 #\c))

; Los dos pasos por separado.
(empaquetada '(a a b c c c))                   ; ⇒ ((a a) (b) (c c c))
(corridas-contadas '((a a) (b) (c c c)))       ; ⇒ ((2 a) (1 b) (3 c))
