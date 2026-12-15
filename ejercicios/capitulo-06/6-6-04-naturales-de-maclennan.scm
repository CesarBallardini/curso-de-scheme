; fuentes: ML-8-ej12, ML-8.29, ML-8.30, ML-8.31, ROJ-3.2-es-cero, BB-3.3, TAPL-5.2-iszro, TAPL-5.2-prd, PLLC-4.7, MIC-ej-naturales, MIC-3.4
;;; propuesto
; Un natural de MacLennan es un par: la izquierda dice si es el cero, y
; la derecha es el predecesor. El cero lleva verdadero a la izquierda
; (su derecha no importa); el sucesor de n, falso a la izquierda y n a la
; derecha. Escribir suma, la suma de dos naturales codificados, por
; recursión sobre el segundo: m + 0 es m, y m + n es el sucesor de
; m + (n - 1). La elección va con si, y como Scheme calcula las dos
; ramas antes de llamar, cada rama va demorada en una lambda sin
; parámetros, y se llama a la elegida, como en el ejemplo 6-6-booleanos.
;    (como-natural (suma (natural-codificado 3) (natural-codificado 2))) ; ⇒ 5

; Del ejemplo 6-6-booleanos.
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> (a -> (a -> a))
(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

; Del ejemplo 6-6-pares.
; firma: a -> (b -> (par-codificado-de a b))
(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

; firma: (par-codificado-de a b) -> a
(define izquierda
  (lambda (p) (p verdadero)))

; firma: (par-codificado-de a b) -> b
(define derecha
  (lambda (p) (p falso)))

; Los naturales de MacLennan.
; firma: natural-codificado
(define cero
  ((par verdadero) verdadero))

; firma: natural-codificado -> natural-codificado
(define sucesor
  (lambda (n) ((par falso) n)))

; firma: natural-codificado -> booleano-codificado
(define cero?
  (lambda (n) (izquierda n)))

; firma: natural-codificado -> natural-codificado
(define predecesor
  (lambda (n) (derecha n)))

; firma: natural-codificado -> natural
(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

; firma: natural -> natural-codificado
(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ...)
;;; solucion
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; si elige una de las dos lambda, y el par de paréntesis de afuera llama
; solo a la elegida.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))
;;; alternativa sin-si
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; El booleano que da (cero? n) ya elige: si solo le pasa las dos ramas.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((cero? n)
     (lambda () m))
    (lambda () (sucesor (suma m (predecesor n)))))))
;;; alternativa pasando-unidades
(define verdadero
  (lambda (a) (lambda (b) a)))

(define falso
  (lambda (a) (lambda (b) b)))

(define (como-booleano c)
  ((c #t) #f))

(define si
  (lambda (c) (lambda (a) (lambda (b) ((c a) b)))))

(define par
  (lambda (a) (lambda (b) (lambda (s) ((s a) b)))))

(define izquierda
  (lambda (p) (p verdadero)))

(define derecha
  (lambda (p) (p falso)))

(define cero
  ((par verdadero) verdadero))

(define sucesor
  (lambda (n) ((par falso) n)))

(define cero?
  (lambda (n) (izquierda n)))

(define predecesor
  (lambda (n) (derecha n)))

(define (como-natural n)
  (if (como-booleano (cero? n))
      0
      (+ 1 (como-natural (predecesor n)))))

(define (natural-codificado k)
  (if (= k 0)
      cero
      (sucesor (natural-codificado (- k 1)))))

; Cada vuelta pasa una unidad de n a m: 3 + 2 es 4 + 1, que es 5 + 0.
; La llamada recursiva queda en posición de cola.
; firma: natural-codificado natural-codificado -> natural-codificado
(define (suma m n)
  ((((si (cero? n))
     (lambda () m))
    (lambda () (suma (sucesor m) (predecesor n))))))
;;; pruebas
(probar "tres más dos"
        (como-natural (suma (natural-codificado 3) (natural-codificado 2)))
        5)
(probar "más cero"
        (como-natural (suma (natural-codificado 4) (natural-codificado 0)))
        4)
(probar "cero más"
        (como-natural (suma (natural-codificado 0) (natural-codificado 4)))
        4)
(probar "cero más cero"
        (como-natural (suma (natural-codificado 0) (natural-codificado 0)))
        0)
(probar "uno más uno"
        (como-natural (suma (natural-codificado 1) (natural-codificado 1)))
        2)
(probar "seis más cuatro"
        (como-natural (suma (natural-codificado 6) (natural-codificado 4)))
        10)
(probar "la suma de una suma"
        (como-natural (suma (suma (natural-codificado 1) (natural-codificado 2))
                            (natural-codificado 3)))
        6)
;;; escribir
; comparar: alfa
; Los naturales de MacLennan como términos. Con PAR, VERDADERO, FALSO,
; IZQUIERDA y DERECHA de la sección, y NO = λp.((p FALSO) VERDADERO):
; CERO = ((PAR VERDADERO) VERDADERO), SUCESOR = λn.((PAR FALSO) n),
; UNO = (SUCESOR CERO), DOS = (SUCESOR UNO), CERO? = λn.(IZQUIERDA n),
; SUCESOR? = λn.(NO (CERO? n)) y PREDECESOR = λn.(DERECHA n). Escribir la
; forma normal de cada uno, como lista, con los nombres reemplazados por
; sus términos.
; ? CERO
'(λ s ((s (λ x (λ y x))) (λ x (λ y x))))
; Dos pasos β: PAR recibe VERDADERO como a y como b, y queda λs.((s a) b) con las dos componentes adentro.
; ? UNO
'(λ s ((s (λ x (λ y y))) (λ s ((s (λ x (λ y x))) (λ x (λ y x))))))
; Un par con FALSO a la izquierda y el CERO, ya reducido, a la derecha. La s de adentro es otra variable: la liga la λs del CERO.
; ? DOS
'(λ s ((s (λ x (λ y y))) (λ s ((s (λ x (λ y y))) (λ s ((s (λ x (λ y x))) (λ x (λ y x))))))))
; Dos pares con FALSO, uno adentro del otro, y el CERO en el fondo: como (() ()) en la sección 4.1, una unidad por cada sucesor.
; ? CERO?
'(λ n (n (λ x (λ y x))))
; El cuerpo (IZQUIERDA n) es un redex: da (n VERDADERO). La forma normal le pasa VERDADERO al natural, como selector.
; ? SUCESOR
'(λ n (λ s ((s (λ x (λ y y))) n)))
; ((PAR FALSO) n) da λs.((s FALSO) n): el par queda esperando el selector, con n sin tocar.
; ? SUCESOR?
'(λ n (((n (λ x (λ y x))) (λ x (λ y y))) (λ x (λ y x))))
; (NO (CERO? n)) da (((CERO? n) FALSO) VERDADERO), y (CERO? n) da (n VERDADERO). Lo que queda no es un redex: n es una variable.
; ? PREDECESOR
'(λ n (n (λ x (λ y y))))
; Como CERO?, con FALSO como selector: le pide al par su derecha.
;;; escribir
; comparar: alfa
; La forma normal de cada aplicación, como lista. Conviene reducir
; primero en un papel, en orden normal, un paso por renglón.
; ? (CERO? CERO)
'(λ x (λ y x))
; Siete pasos: CERO? e IZQUIERDA le pasan VERDADERO al CERO, el par se lo aplica a sus dos componentes, y VERDADERO elige la izquierda, que es VERDADERO.
; ? (CERO? UNO)
'(λ x (λ y y))
; El par del UNO le aplica VERDADERO a FALSO y al CERO, y VERDADERO se queda con FALSO. El CERO de la derecha se descarta sin reducirlo.
; ? (PREDECESOR DOS)
'(λ s ((s (λ x (λ y y))) (λ s ((s (λ x (λ y x))) (λ x (λ y x))))))
; DERECHA le pide al DOS su derecha, que es el UNO: el predecesor es un solo selector, sin cuentas.
; ? (SUCESOR? CERO)
'(λ x (λ y y))
; (CERO? CERO) da VERDADERO, y NO lo cambia por FALSO.
