; fuentes: ML-8.11, ML-8.12, ML-8.13, TAPL-5.2.1, PLLC-4.4, MIC-2.3, MIC-ej-or, MIC-3.1, MIC-3.2, MIC-3.3
;;; propuesto
; Los booleanos codificados eligen entre dos valores: verdadero se queda
; con el primero y falso con el segundo. Escribir, currificadas como y:
; - o, la disyunción: si p es verdadero, el resultado es verdadero; si
;   no, es q;
; - booleanos-iguales?, que da verdadero si p y q son el mismo booleano,
;   y falso si no.
; Las dos devuelven un booleano codificado.
;    (como-booleano ((o falso) verdadero))                ; ⇒ #t
;    (como-booleano ((booleanos-iguales? falso) falso))   ; ⇒ #t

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

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  ...)

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define booleanos-iguales?
  ...)
;;; solucion
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; Si p es verdadero elige verdadero, sin mirar q; si es falso, elige q.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p verdadero) q))))

; Si p es verdadero, son iguales cuando q lo es: el resultado es q. Si p
; es falso, son iguales cuando q es falso: el resultado es (no q).
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define booleanos-iguales?
  (lambda (p) (lambda (q) ((p q) (no q)))))
;;; alternativa de-morgan
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; La ley de De Morgan: p o q es lo contrario de «ni p ni q».
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) (no ((y (no p)) (no q))))))

; La ecuación de MacLennan: son iguales si los dos son verdaderos o los
; dos son falsos.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define booleanos-iguales?
  (lambda (p)
    (lambda (q)
      ((o ((y p) q)) ((y (no p)) (no q))))))
;;; alternativa elige-p
; firma: booleano-codificado
(define verdadero
  (lambda (a) (lambda (b) a)))

; firma: booleano-codificado
(define falso
  (lambda (a) (lambda (b) b)))

; firma: booleano-codificado -> booleano
(define (como-booleano c)
  ((c #t) #f))

; firma: booleano-codificado -> booleano-codificado
(define no
  (lambda (p) ((p falso) verdadero)))

; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define y
  (lambda (p) (lambda (q) ((p q) falso))))

; Si p es verdadero, el resultado es verdadero, y verdadero es p mismo:
; p puede elegirse a sí mismo.
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define o
  (lambda (p) (lambda (q) ((p p) q))))

; Lo mismo con los papeles cambiados: q elige entre p y (no p).
; firma: booleano-codificado -> (booleano-codificado -> booleano-codificado)
(define booleanos-iguales?
  (lambda (p) (lambda (q) ((q p) (no p)))))
;;; pruebas
(probar "verdadero o verdadero"
        (como-booleano ((o verdadero) verdadero))
        #t)
(probar "verdadero o falso"
        (como-booleano ((o verdadero) falso))
        #t)
(probar "falso o verdadero"
        (como-booleano ((o falso) verdadero))
        #t)
(probar "falso o falso"
        (como-booleano ((o falso) falso))
        #f)
(probar "la disyunción devuelve un booleano que elige"
        ((((o falso) verdadero) 'lluvia) 'sol)
        'lluvia)
(probar "verdadero y verdadero son iguales"
        (como-booleano ((booleanos-iguales? verdadero) verdadero))
        #t)
(probar "verdadero y falso no son iguales"
        (como-booleano ((booleanos-iguales? verdadero) falso))
        #f)
(probar "falso y verdadero no son iguales"
        (como-booleano ((booleanos-iguales? falso) verdadero))
        #f)
(probar "falso y falso son iguales"
        (como-booleano ((booleanos-iguales? falso) falso))
        #t)
(probar "la igualdad devuelve un booleano que elige"
        ((((booleanos-iguales? falso) verdadero) 'lluvia) 'sol)
        'sol)
(probar "la igualdad de dos disyunciones"
        (como-booleano ((booleanos-iguales? ((o falso) falso))
                        ((o falso) verdadero)))
        #f)
;;; escribir
; comparar: alfa
; La reducción de ((O FALSO) VERDADERO) en orden normal, con
; O = λp.λq.((p VERDADERO) q): el término que queda después de cada paso
; β, como lista, uno por fila. Los términos van enteros: VERDADERO es
; λx.λy.x y FALSO es λx.λy.y.
; ? Después del paso 1.
'((λ q (((λ x (λ y y)) (λ x (λ y x))) q)) (λ x (λ y x)))
; El término entero no es un redex: su operador es la aplicación (O FALSO), que sí lo es. FALSO entra en lugar de p.
; ? Después del paso 2.
'(((λ x (λ y y)) (λ x (λ y x))) (λ x (λ y x)))
; Ahora el término entero es un redex: VERDADERO entra en lugar de q.
; ? Después del paso 3.
'((λ y y) (λ x (λ y x)))
; El redex de más afuera a la izquierda es (FALSO VERDADERO): FALSO descarta su primer argumento y queda la identidad.
; ? Después del paso 4: la forma normal.
'(λ x (λ y x))
; La identidad devuelve VERDADERO: la fila «falso o verdadero» de la tabla da verdadero.
;;; escribir
; comparar: alfa
; La forma normal de una fila de la tabla de la igualdad, como lista.
; IGUALES es el término de booleanos-iguales?, el que se haya escrito.
; ? ((IGUALES VERDADERO) FALSO)
'(λ x (λ y y))
; Con IGUALES = λp.λq.((p q) (NO q)), VERDADERO elige q, que es FALSO. Cualquier igualdad correcta llega a la misma forma normal: FALSO.
; ? ((IGUALES FALSO) FALSO)
'(λ x (λ y x))
; FALSO elige (NO FALSO), que se reduce a VERDADERO.
;;; escribir
; comparar: beta
; Un término, como lista, que se comporte como se pide. Vale cualquier
; término con la misma forma normal. Los términos van enteros, sin los
; nombres en mayúsculas.
; ? La disyunción de FALSO y VERDADERO escrita sin O, solo con NO, Y y
;   los dos booleanos (ley de De Morgan).
'((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (((λ p (λ q ((p q) (λ x (λ y y))))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y y)))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x)))))
; Es (NO ((Y (NO FALSO)) (NO VERDADERO))): «ni falso ni verdadero» es falso, y su negación, verdadero. La forma normal es VERDADERO, la de ((O FALSO) VERDADERO).
; ? La igualdad de VERDADERO consigo mismo escrita sin IGUALES, como
;   «los dos verdaderos o los dos falsos», con O, Y y NO.
'(((λ p (λ q ((p (λ x (λ y x))) q))) (((λ p (λ q ((p q) (λ x (λ y y))))) (λ x (λ y x))) (λ x (λ y x)))) (((λ p (λ q ((p q) (λ x (λ y y))))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x)))) ((λ p ((p (λ x (λ y y))) (λ x (λ y x)))) (λ x (λ y x)))))
; Es ((O ((Y VERDADERO) VERDADERO)) ((Y (NO VERDADERO)) (NO VERDADERO))). La primera conjunción ya es VERDADERO, y la disyunción da VERDADERO. Vale también con la O que se haya escrito.
