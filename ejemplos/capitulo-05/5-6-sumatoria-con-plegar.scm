; fuentes: L6-ej13
; La sumatoria de la sección 5.2: el término, el primer valor, el paso y
; la cota, todo en una sola recursión.
; firma: (entero -> numero) entero (entero -> entero) entero -> numero
(define (sumatoria termino a siguiente b)
  (if (> a b)
      0
      (+ (termino a)
         (sumatoria termino (siguiente a) siguiente b))))

(sumatoria (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 4) ; ⇒ 30

; La misma cuenta, en tres etapas separadas. Primera etapa: los valores
; de i, como lista. intervalo es el de la sección 3.6.
; firma: entero entero -> (lista-de entero)
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

; firma: (a b -> b) b (lista-de a) -> b
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(intervalo 1 4)                                ; ⇒ (1 2 3 4)

; Segunda etapa: el término de cada uno, con map.
(map (lambda (i) (* i i)) (intervalo 1 4))     ; ⇒ (1 4 9 16)

; Tercera etapa: la suma, con un plegado.
(plegar-derecha + 0 (map (lambda (i) (* i i)) (intervalo 1 4))) ; ⇒ 30

; Juntas, en una función: se leen de adentro hacia afuera.
; firma: (entero -> numero) entero entero -> numero
(define (suma-de-terminos termino a b)
  (plegar-derecha + 0 (map termino (intervalo a b))))

(suma-de-terminos (lambda (i) (* i i)) 1 4)    ; ⇒ 30
(suma-de-terminos (lambda (i) i) 1 10)         ; ⇒ 55
(suma-de-terminos (lambda (i) (/ 1 i)) 1 4)    ; ⇒ 25/12
(suma-de-terminos (lambda (i) i) 5 4)          ; ⇒ 0

; Cada etapa se cambia sola. Con * y 1 en el plegado, el factorial.
(plegar-derecha * 1 (intervalo 1 5))           ; ⇒ 120

; Con un filtro en el medio, la suma de los cuadrados de los impares de
; 1 a 9. filtrar es el de la sección 5.4.
; firma: (a -> booleano) (lista-de a) -> (lista-de a)
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(plegar-derecha + 0 (map (lambda (i) (* i i)) (filtrar odd? (intervalo 1 9)))) ; ⇒ 165

; Con componer y las secciones de la sección 5.3, la tubería es una
; función que no nombra la lista: se lee de derecha a izquierda.
; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (a b -> c) a -> (b -> c)
(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

; firma: (lista-de entero) -> entero
(define suma-de-cuadrados-de-impares
  (componer (lambda (l) (plegar-derecha + 0 l))
            (componer (seccion-izquierda map (lambda (i) (* i i)))
                      (seccion-izquierda filtrar odd?))))

(suma-de-cuadrados-de-impares (intervalo 1 9)) ; ⇒ 165
(suma-de-cuadrados-de-impares '(2 4 6))        ; ⇒ 0

; Lo que cuesta: la versión en etapas arma dos listas intermedias, una
; de los valores de i y otra de los términos, que la sumatoria no arma.
(length (intervalo 1 1000))                    ; ⇒ 1000
(suma-de-terminos (lambda (i) i) 1 1000)       ; ⇒ 500500
(sumatoria (lambda (i) i) 1 (lambda (i) (+ i 1)) 1000) ; ⇒ 500500
