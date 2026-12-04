; fuentes: 61A-H1.3
;;; propuesto
; Para contestar una frase dicha por otro, se cambian los pronombres de
; primera persona por los de segunda y al revés. Una frase es una lista
; de símbolos.
; pronombre-cambiado: me y te, mi y tu, mis y tus, cada uno por el otro;
; cualquier otra palabra queda igual.
; con-pronombres-cambiados: la frase con cada pronombre cambiado. Un caso
; especial tiene dos palabras: con vos se cambia por la palabra conmigo,
; y conmigo por las dos palabras con vos.
; (con-pronombres-cambiados '(me gusta tu idea)) ; ⇒ (te gusta mi idea)
; (con-pronombres-cambiados '(mis primos vienen con vos)) ; ⇒ (tus primos vienen conmigo)

; firma: simbolo -> simbolo
(define (pronombre-cambiado p)
  ...)

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (con-pronombres-cambiados frase)
  ...)
;;; solucion
; firma: simbolo -> simbolo
(define (pronombre-cambiado p)
  (cond ((eq? p 'me) 'te)
        ((eq? p 'te) 'me)
        ((eq? p 'mi) 'tu)
        ((eq? p 'tu) 'mi)
        ((eq? p 'mis) 'tus)
        ((eq? p 'tus) 'mis)
        (else p)))

; Tres casos para un cons: empieza con las dos palabras con vos, empieza
; con conmigo, o empieza con cualquier otra.
; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (con-pronombres-cambiados frase)
  (cond ((null? frase) '())
        ((and (eq? (car frase) 'con)
              (pair? (cdr frase))
              (eq? (car (cdr frase)) 'vos))
         (cons 'conmigo (con-pronombres-cambiados (cdr (cdr frase)))))
        ((eq? (car frase) 'conmigo)
         (cons 'con (cons 'vos (con-pronombres-cambiados (cdr frase)))))
        (else (cons (pronombre-cambiado (car frase))
                    (con-pronombres-cambiados (cdr frase))))))
;;; pruebas
(probar "una palabra" (pronombre-cambiado 'mis) 'tus)
(probar "una palabra que no cambia" (pronombre-cambiado 'casa) 'casa)
(probar "gusto" (con-pronombres-cambiados '(me gusta tu idea)) '(te gusta mi idea))
(probar "con vos" (con-pronombres-cambiados '(mis primos vienen con vos)) '(tus primos vienen conmigo))
(probar "conmigo" (con-pronombres-cambiados '(tu perro sale conmigo)) '(mi perro sale con vos))
(probar "con otra cosa" (con-pronombres-cambiados '(con mi hermana)) '(con tu hermana))
(probar "con al final" (con-pronombres-cambiados '(te vas con)) '(me vas con))
(probar "ida y vuelta" (con-pronombres-cambiados (con-pronombres-cambiados '(mis tus conmigo con vos))) '(mis tus conmigo con vos))
(probar "la vacía" (con-pronombres-cambiados '()) '())
