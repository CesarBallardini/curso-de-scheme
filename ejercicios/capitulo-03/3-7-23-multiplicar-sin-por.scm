; fuentes: CS3-fa02-mt2-P3a, CS3-fa02-mt2-P3b
;;; propuesto
; Sobre naturales, sin * y sumando solo de a 1. suma-por-sucesor y
; producto-por-sumas, del ejemplo de la sección 2.6, ya están escritas, y
; dejan operaciones pendientes.
; suma-por-sucesor-de-cola: a + b, pasando de a uno de b a a. La llamada
; recursiva tiene que estar en posición de cola.
; Invariante: a + b vale lo mismo en todas las llamadas.
; producto-por-sumas-desde: p + a · b, con p como acumulador y
; suma-por-sucesor-de-cola para cada suma.
; Invariante: p + a · b vale lo mismo en todas las llamadas.
; producto-por-sumas-de-cola: a · b, con producto-por-sumas-desde.
; (suma-por-sucesor-de-cola 5 3) ; ⇒ 8
; (producto-por-sumas-de-cola 6 7) ; ⇒ 42

(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; firma: natural natural -> natural
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))

; firma: natural natural -> natural
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; firma: natural natural -> natural
(define (suma-por-sucesor-de-cola a b)
  ...)

; firma: natural natural natural -> natural
(define (producto-por-sumas-desde a b p)
  ...)

; firma: natural natural -> natural
(define (producto-por-sumas-de-cola a b)
  ...)
;;; solucion
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))

; firma: natural natural -> natural
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (sucesor (suma-por-sucesor a (predecesor b)))))

; firma: natural natural -> natural
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (predecesor b)))))

; Invariante: a + b vale lo mismo en todas las llamadas.
; firma: natural natural -> natural
(define (suma-por-sucesor-de-cola a b)
  (if (zero? b)
      a
      (suma-por-sucesor-de-cola (sucesor a) (predecesor b))))

; Invariante: p + a · b vale lo mismo en todas las llamadas.
; firma: natural natural natural -> natural
(define (producto-por-sumas-desde a b p)
  (if (zero? b)
      p
      (producto-por-sumas-desde a
                                (predecesor b)
                                (suma-por-sucesor-de-cola p a))))

; firma: natural natural -> natural
(define (producto-por-sumas-de-cola a b)
  (producto-por-sumas-desde a b 0))
;;; pruebas
(probar "suma de cola" (suma-por-sucesor-de-cola 5 3) 8)
(probar "suma de cola con cero" (suma-por-sucesor-de-cola 0 0) 0)
(probar "suma de cola grande" (suma-por-sucesor-de-cola 1 100000) 100001)
(probar "producto de cola" (producto-por-sumas-de-cola 6 7) 42)
(probar "producto por cero" (producto-por-sumas-de-cola 9 0) 0)
(probar "cero por algo" (producto-por-sumas-de-cola 0 9) 0)
(probar "producto por uno" (producto-por-sumas-de-cola 13 1) 13)
(probar "producto-por-sumas-desde suma p" (producto-por-sumas-desde 4 5 3) 23)
(probar "como el de la sección 2.6"
        (producto-por-sumas-de-cola 37 23) (producto-por-sumas 37 23))
(probar "producto mediano" (producto-por-sumas-de-cola 300 200) 60000)
;;; clasificar
; opciones: iterativo, recursivo
"¿Qué proceso genera suma-por-sucesor, de la sección 2.6?" ; ⇒ recursivo
; La llamada recursiva es el argumento de sucesor: cada capa espera su valor para sumarle 1.
"¿Qué proceso genera producto-por-sumas, de la sección 2.6?" ; ⇒ recursivo
; La llamada recursiva es un argumento de suma-por-sucesor: las sumas quedan pendientes, una por cada unidad de b.
"¿Qué proceso genera producto-por-sumas-desde?" ; ⇒ iterativo
; Su llamada recursiva es la última cosa que hace; la suma se calcula antes, como argumento, y es a su vez iterativa.
