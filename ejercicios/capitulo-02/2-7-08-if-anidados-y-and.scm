; fuentes: ML-2.2
; Demostrar que dos if anidados equivalen a un cond con and:
;   (if p (if q x y) z) = (cond ((and p q) x) (p y) (else z))
; partiendo en casos según p y q. Después, comparar los dos lados cuando q
; no tiene valor.
;;; contexto
; La conjunción como procedimiento, con if, para comparar con and; y dos
; números para la fila de escribir.
(define (conjuncion p q) (if p q #f))
(define a 5)
(define b -1)
;;; clasificar
; Elegir lo que justifica cada paso, o «no vale» si el paso es falso. En
; cada caso se reemplazan p y q por sus valores.
; opciones: regla del if con condición verdadera, regla del if con condición falsa, regla del and, regla del cond, no vale
"Si p es #f: (if #f (if q x y) z) = z"         ; ⇒ regla del if con condición falsa
; El if de afuera tiene la condición #f: vale z, y el if de adentro no se mira.
"Si p es #f: (cond ((and #f q) x) (#f y) (else z)) = (cond (#f x) (#f y) (else z))" ; ⇒ regla del and
; (and #f q) vale #f sin evaluar q: and se detiene en el primer #f.
"Si p es #f: (cond (#f x) (#f y) (else z)) = z" ; ⇒ regla del cond
; Las dos primeras cláusulas se tachan y responde el else. Los dos lados valen z.
"Si p y q son #t: (if #t (if #t x y) z) = (if #t x y)" ; ⇒ regla del if con condición verdadera
; El if de afuera elige su consecuencia, que es el if de adentro.
"Si p y q son #t: (if #t x y) = x"             ; ⇒ regla del if con condición verdadera
; Y el de adentro, la suya.
"Si p y q son #t: (cond ((and #t #t) x) (#t y) (else z)) = (cond (#t x) (#t y) (else z))" ; ⇒ regla del and
; (and #t #t) vale #t.
"Si p y q son #t: (cond (#t x) (#t y) (else z)) = x" ; ⇒ regla del cond
; La primera cláusula se cumple. Los dos lados valen x.
"Si p es #t y q es #f: (if #t (if #f x y) z) = (if #f x y)" ; ⇒ regla del if con condición verdadera
; El if de afuera elige su consecuencia.
"Si p es #t y q es #f: (if #f x y) = x"        ; ⇒ no vale
; Con la condición #f, el if de adentro vale y, no x.
"Si p es #t y q es #f: (cond ((and #t #f) x) (#t y) (else z)) = x" ; ⇒ no vale
; (and #t #f) es #f, así que la primera cláusula se tacha; responde la segunda, y. Los dos lados valen y.
;;; escribir
; ? El lado derecho, el cond con and, para p = (> a 0), q = (> b 0),
;   x = 1, y = 2 y z = 3. a y b ya están definidos.
(cond ((and (> a 0) (> b 0)) 1) ((> a 0) 2) (else 3))
; Con a = 5 y b = -1, p es verdadero y q es falso: los dos lados valen 2. Verificar compara solo el valor.
;;; predecir
; q es (car '()), que no tiene valor: es un error.
(if #f (if (car '()) 1 2) 3)                   ; ⇒ 3
; Con p falso, el if de adentro no se evalúa.
(cond ((and #f (car '())) 1) (#f 2) (else 3))  ; ⇒ 3
; and se detiene en el #f sin evaluar q: los dos lados se comportan igual.
(if #t (if (car '()) 1 2) 3)                   ; ⇒ error
; Con p verdadero, el if de adentro evalúa q: error.
(cond ((and #t (car '())) 1) (#t 2) (else 3))  ; ⇒ error
; and evalúa q: el mismo error. Otra vez, los dos lados igual.
(cond ((conjuncion #f (car '())) 1) (#f 2) (else 3)) ; ⇒ error
; Con el procedimiento conjuncion en lugar de and, los operandos se evalúan antes de aplicarlo (sección 2.6), aunque p sea #f: el lado derecho da error donde el izquierdo vale 3. La ecuación necesita que la conjunción no evalúe q cuando p es falso.
