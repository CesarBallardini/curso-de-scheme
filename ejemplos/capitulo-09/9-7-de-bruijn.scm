; fuentes: TAPL-6-de-bruijn, TAPL-6.3-beta
; Términos sin nombres. Con los índices de De Bruijn del ejercicio 6-4-20
; no hay nombres que capturar, pero un índice depende de cuántas λ lo
; rodean: cuando un término entra debajo de una λ, o sale de una, sus
; índices libres se corren. Eso es el desplazamiento, y la regla β sin
; nombres lo usa dos veces.

; La interfaz de los términos (ejercicio 6-4-06, dada): una variable es
; un símbolo distinto de λ, una abstracción (λ x m), una aplicación (m n).
; firma: valor -> booleano
(define (variable? t)
  (and (symbol? t)
       (not (eq? t 'λ))))
; firma: valor -> booleano
(define (abstraccion? t)
  (and (list? t)
       (= (length t) 3)
       (eq? (car t) 'λ)))
; firma: valor -> booleano
(define (aplicacion? t)
  (and (list? t)
       (= (length t) 2)
       (not (eq? (car t) 'λ))))
; firma: termino -> simbolo
(define (nombre-de-variable t)
  t)
; firma: termino -> simbolo
(define (parametro-de t)
  (cadr t))
; firma: termino -> termino
(define (cuerpo-de t)
  (caddr t))
; firma: termino -> termino
(define (operador-de t)
  (car t))
; firma: termino -> termino
(define (operando-de t)
  (cadr t))
; firma: simbolo -> termino
(define (crea-variable x)
  x)
; firma: simbolo termino -> termino
(define (crea-abstraccion x m)
  (list 'λ x m))
; firma: termino termino -> termino
(define (crea-aplicacion m n)
  (list m n))

; en-indices-de-bruijn, del ejercicio 6-4-20 (dada): cada abstracción
; (λ x m) queda (λ m'), cada aparición ligada es la cantidad de λ que hay
; entre ella y la suya, contando desde 0, y las libres quedan con su
; nombre. ligadas tiene los parámetros de las λ de alrededor, de la más
; cercana a la más lejana.
; firma: simbolo (lista-de simbolo) -> (o-falso natural)
(define (indice-de-ligadura x ligadas)
  (cond ((null? ligadas) #f)
        ((eq? x (car ligadas)) 0)
        (else
         (let ((en-el-resto (indice-de-ligadura x (cdr ligadas))))
           (if en-el-resto (+ en-el-resto 1) #f)))))
; firma: termino (lista-de simbolo) -> termino-sin-nombres
(define (en-indices-con-ligadas t ligadas)
  (cond ((variable? t)
         (let ((indice (indice-de-ligadura t ligadas)))
           (if indice indice t)))
        ((abstraccion? t)
         (list 'λ (en-indices-con-ligadas (cuerpo-de t)
                                          (cons (parametro-de t) ligadas))))
        (else
         (list (en-indices-con-ligadas (operador-de t) ligadas)
               (en-indices-con-ligadas (operando-de t) ligadas)))))
; firma: termino -> termino-sin-nombres
(define (en-indices-de-bruijn t)
  (en-indices-con-ligadas t '()))

; alfa-equivalentes?, del ejercicio 6-4-21 (dada): dos términos son
; α-equivalentes si sin nombres son la misma lista.
; firma: termino termino -> booleano
(define (alfa-equivalentes? t1 t2)
  (equal? (en-indices-de-bruijn t1) (en-indices-de-bruijn t2)))

; Los términos sin nombres, con la escritura del ejercicio 6-4-20: un
; índice es un natural, una variable libre es un símbolo, una
; abstracción es (λ m) y una aplicación es (m n). Las aplicaciones y
; las libres se miran con aplicacion?, variable?, operador-de,
; operando-de y crea-aplicacion de la interfaz de los términos.
; firma: valor -> booleano
(define (indice? t)
  (number? t))
; firma: valor -> booleano
(define (abstraccion-sin-nombres? t)
  (and (list? t)
       (= (length t) 2)
       (eq? (car t) 'λ)))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (cuerpo-sin-nombres t)
  (cadr t))
; firma: termino-sin-nombres -> termino-sin-nombres
(define (crea-abstraccion-sin-nombres m)
  (list 'λ m))

; desplazado: t con sus índices libres corridos en d. Debajo de c λ de
; t, los índices menores que c apuntan a esas λ y quedan como están; los
; otros apuntan afuera de t y suben d (bajan, si d es negativo). c crece
; en uno al entrar en una λ.
; firma: entero natural termino-sin-nombres -> termino-sin-nombres
(define (desplazado d c t)
  (cond ((indice? t) (if (< t c) t (+ t d)))
        ((variable? t) t)
        ((abstraccion-sin-nombres? t)
         (crea-abstraccion-sin-nombres (desplazado d (+ c 1) (cuerpo-sin-nombres t))))
        (else (crea-aplicacion (desplazado d c (operador-de t))
                               (desplazado d c (operando-de t))))))

; De nombres a índices. Un término de la cátedra: z e y son libres y
; quedan con su nombre.
(en-indices-de-bruijn '(λ x (λ y (x y))))              ; ⇒ (λ (λ (1 0)))
(define de-la-catedra '((λ x (λ y ((x y) z))) (λ w (w y))))
(en-indices-de-bruijn de-la-catedra)                   ; ⇒ ((λ (λ ((1 0) z))) (λ (0 y)))

; Otros nombres ligados, los mismos índices: α-equivalencia es igualdad.
(equal? (en-indices-de-bruijn de-la-catedra)
        (en-indices-de-bruijn '((λ u (λ v ((u v) z))) (λ q (q y)))))
                                                       ; ⇒ #t

; La vuelta: cada λ recibe un nombre. Uno nuevo por λ, distinto de los
; de las λ de alrededor y de las libres, da los mismos índices.
(define sin-nombres '(λ (λ (0 (1 z)))))
(en-indices-de-bruijn '(λ x1 (λ x2 (x2 (x1 z)))))      ; ⇒ (λ (λ (0 (1 z))))
; El mismo nombre en las dos λ: la de adentro tapa a la de afuera.
(en-indices-de-bruijn '(λ x (λ x (x (x z)))))          ; ⇒ (λ (λ (0 (0 z))))
; El nombre de una libre: la λ captura a z.
(en-indices-de-bruijn '(λ x1 (λ z (z (x1 z)))))        ; ⇒ (λ (λ (0 (1 0))))

; Un trozo puede tener índices libres: en el cuerpo de sin-nombres, el 1
; apunta a una λ que quedó afuera. Con nombres, es el cuerpo con x1
; libre, y la lista ligadas de 6-4-20 le da su número.
(cuerpo-sin-nombres sin-nombres)                       ; ⇒ (λ (0 (1 z)))
(en-indices-con-ligadas '(λ x2 (x2 (x1 z))) '(x1))     ; ⇒ (λ (0 (1 z)))

; El desplazamiento corre los índices libres y deja los ligados.
(desplazado 1 0 '(λ (0 (1 z))))                        ; ⇒ (λ (0 (2 z)))
(desplazado 1 0 sin-nombres)                           ; ⇒ (λ (λ (0 (1 z))))
(desplazado 2 0 '((0 (λ (0 1))) a))                    ; ⇒ ((2 (λ (0 3))) a)
(desplazado 1 1 '(0 1))                                ; ⇒ (0 2)
(desplazado -1 0 '(λ (0 (2 z))))                       ; ⇒ (λ (0 (1 z)))
; Subir uno es poner una λ más entre el trozo y las suyas: con nombres,
; un nombre más al frente de ligadas.
(en-indices-con-ligadas '(λ x2 (x2 (x1 z))) '(otra x1))
                                                       ; ⇒ (λ (0 (2 z)))

; Un paso β sin nombres, con λz.((λx.λy.(x (y z))) z): el redex está
; debajo de la λz, y su argumento, z, es un índice libre del redex.
(define con-una-libre '(λ z ((λ x (λ y (x (y z)))) z)))
(en-indices-de-bruijn con-una-libre)                   ; ⇒ (λ ((λ (λ (1 (0 2)))) 0))
(define redex '((λ (λ (1 (0 2)))) 0))
; 1. El argumento sube uno, porque va a quedar debajo de la λ del redex.
(desplazado 1 0 (operando-de redex))                   ; ⇒ 1
; 2. Se sustituye, a mano, en el cuerpo (λ (1 (0 2))): debajo de su λ,
; el 0 del redex es el 1, y lo que entra sube otra vez, a 2.
(define sustituido-a-mano '(λ (2 (0 2))))
; 3. La λ del redex desaparece: el resultado baja uno.
(desplazado -1 0 sustituido-a-mano)                    ; ⇒ (λ (1 (0 1)))
(crea-abstraccion-sin-nombres (desplazado -1 0 sustituido-a-mano))
                                                       ; ⇒ (λ (λ (1 (0 1))))
; Con nombres, el paso da λz.λy.(z (y z)): los mismos índices.
(en-indices-de-bruijn '(λ z (λ y (z (y z)))))          ; ⇒ (λ (λ (1 (0 1))))

; Sin subir el argumento, lo que entra es 0 y, debajo de la λ, 1: el
; resultado es otro término, en el que la λy capturó a z.
(desplazado -1 0 '(λ (1 (0 2))))                       ; ⇒ (λ (0 (0 1)))
(en-indices-de-bruijn '(λ z (λ y (y (y z)))))          ; ⇒ (λ (λ (0 (0 1))))
