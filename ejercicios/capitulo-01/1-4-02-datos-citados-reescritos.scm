; fuentes: HtDP2e-ej-381, HtDP2e-ej-231
;;; propuesto
; Cada dato citado se reescribe dos veces:
; - con list, sin citar ninguna lista (los símbolos sí se citan: 'rojo);
; - solo con cons y '(), sin list ni listas citadas.

; 1. '(1 "uno" 2 #f 3 "tres")
(define con-list-1 ...)
(define con-cons-1 ...)

; 2. '(("ana" 31) ("beto" 27) ("carla" 45))
(define con-list-2 ...)
(define con-cons-2 ...)

; 3. '(semaforo ((inicial rojo)) (cambio ((de rojo) (a verde))))
(define con-list-3 ...)
(define con-cons-3 ...)
;;; solucion
(define con-list-1 (list 1 "uno" 2 #f 3 "tres"))
(define con-cons-1
  (cons 1 (cons "uno" (cons 2 (cons #f (cons 3 (cons "tres" '())))))))

(define con-list-2 (list (list "ana" 31) (list "beto" 27) (list "carla" 45)))
(define con-cons-2
  (cons (cons "ana" (cons 31 '()))
        (cons (cons "beto" (cons 27 '()))
              (cons (cons "carla" (cons 45 '()))
                    '()))))

(define con-list-3
  (list 'semaforo
        (list (list 'inicial 'rojo))
        (list 'cambio (list (list 'de 'rojo) (list 'a 'verde)))))
(define con-cons-3
  (cons 'semaforo
        (cons (cons (cons 'inicial (cons 'rojo '())) '())
              (cons (cons 'cambio
                          (cons (cons (cons 'de (cons 'rojo '()))
                                      (cons (cons 'a (cons 'verde '())) '()))
                                '()))
                    '()))))
;;; pruebas
(probar "1: con list" con-list-1 '(1 "uno" 2 #f 3 "tres"))
(probar "1: con cons" con-cons-1 '(1 "uno" 2 #f 3 "tres"))
(probar "2: con list" con-list-2 '(("ana" 31) ("beto" 27) ("carla" 45)))
(probar "2: con cons" con-cons-2 '(("ana" 31) ("beto" 27) ("carla" 45)))
(probar "3: con list" con-list-3 '(semaforo ((inicial rojo)) (cambio ((de rojo) (a verde)))))
(probar "3: con cons" con-cons-3 '(semaforo ((inicial rojo)) (cambio ((de rojo) (a verde)))))
