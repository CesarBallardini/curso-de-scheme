; fuentes: UCO-T4-EJ1, ST97-PS1
;;; propuesto
; Tres series, cada una con un let con nombre y acumuladores.
; A. suma-de-reciprocos-de-cuadrados: 1/1² + 1/2² + ... + 1/k², exacta.
; (suma-de-reciprocos-de-cuadrados 3) ; ⇒ 49/36
(define (suma-de-reciprocos-de-cuadrados k)
  ...)
; B. pi-octavos: la suma, de i = 1 a k, de 1 / ((4i − 3)(4i − 1)); tiende a
; π/8. Que el acumulador empiece en 0.0, para trabajar con inexactos.
(define (pi-octavos k)
  ...)
; C. seno-aproximado: x − x³/3! + x⁵/5! − ... con k + 1 términos. Cada
; término sale del anterior: se multiplica por −x² y se divide por
; (2i + 2)(2i + 3).
(define (seno-aproximado x k)
  ...)
;;; solucion
(define (suma-de-reciprocos-de-cuadrados k)
  (let sumar ((i 1) (suma 0))
    (if (> i k)
        suma
        (sumar (+ i 1) (+ suma (/ 1 (* i i)))))))
(define (pi-octavos k)
  (let sumar ((i 1) (suma 0.0))
    (if (> i k)
        suma
        (sumar (+ i 1) (+ suma (/ 1 (* (- (* 4 i) 3) (- (* 4 i) 1))))))))
(define (seno-aproximado x k)
  (let sumar ((i 0) (termino x) (suma 0))
    (if (> i k)
        suma
        (sumar (+ i 1)
               (/ (* (- termino) x x) (* (+ (* 2 i) 2) (+ (* 2 i) 3)))
               (+ suma termino)))))
;;; pruebas
(probar "A: (suma-de-reciprocos-de-cuadrados 3)" (suma-de-reciprocos-de-cuadrados 3) 49/36)
(probar "A: (suma-de-reciprocos-de-cuadrados 0)" (suma-de-reciprocos-de-cuadrados 0) 0)
(probar "A: (suma-de-reciprocos-de-cuadrados 1)" (suma-de-reciprocos-de-cuadrados 1) 1)
(probar-aprox "B: (pi-octavos 1)" (pi-octavos 1) 0.3333333333333333 1e-12)
(probar-aprox "B: (pi-octavos 2)" (pi-octavos 2) 0.3619047619047619 1e-12)
(probar-aprox "B: (* 8 (pi-octavos 2000))" (* 8 (pi-octavos 2000)) 3.141592653589793 1e-3)
(probar-aprox "C: (seno-aproximado 0 5)" (seno-aproximado 0 5) 0 1e-12)
(probar-aprox "C: (seno-aproximado 1.0 6)" (seno-aproximado 1.0 6) 0.8414709848078965 1e-9)
(probar-aprox "C: (seno-aproximado 0.5 4)" (seno-aproximado 0.5 4) 0.479425538604203 1e-9)
(probar-aprox "C: (seno-aproximado 1.0 0)" (seno-aproximado 1.0 0) 1 1e-12)
