; fuentes: HtDP2e-ej-514
;;; propuesto
; Definir tres términos distintos, como listas, en los que la variable x
; aparece a la vez libre (al menos una vez) y ligada (al menos una vez).
; Por ejemplo, (λ x (x y)) no sirve: su x está ligada, pero no libre.
; firma: termino
(define termino-1
  ...)

; firma: termino
(define termino-2
  ...)

; firma: termino
(define termino-3
  ...)
;;; solucion
; Una x afuera de la abstracción, en el operador, y otra adentro.
; firma: termino
(define termino-1
  '(x (λ x x)))

; La abstracción aplicada a x: el término del ★ 6-4-02.
; firma: termino
(define termino-2
  '((λ x (x y)) x))

; Dentro de una λ que liga otra variable, x sigue libre; más adentro,
; λx la liga.
; firma: termino
(define termino-3
  '(λ y (x (λ x (y x)))))
;;; alternativa los-mas-chicos
; Con la identidad, la abstracción más chica que liga x, y una x suelta
; afuera.
; firma: termino
(define termino-1
  '((λ x x) x))

; firma: termino
(define termino-2
  '(x (λ x x)))

; La aplicación entera, dentro de una λ que no liga x.
; firma: termino
(define termino-3
  '(λ y ((λ x x) x)))
;;; pruebas
(probar "termino-1 es un término"
        (letrec ((termino?
                   (lambda (t)
                     (cond ((symbol? t) (not (eq? t 'λ)))
                           ((and (list? t) (= (length t) 3) (eq? (car t) 'λ))
                            (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ))
                                 (termino? (caddr t))))
                           ((and (list? t) (= (length t) 2))
                            (and (termino? (car t)) (termino? (cadr t))))
                           (else #f)))))
          (termino? termino-1))
        #t)
(probar "termino-1 tiene una x libre"
        (letrec ((libre?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ)
                            (and (not (eq? (cadr t) x)) (libre? x (caddr t))))
                           (else (or (libre? x (car t)) (libre? x (cadr t))))))))
          (libre? 'x termino-1))
        #t)
(probar "termino-1 tiene una x ligada"
        (letrec ((aparece?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ) (aparece? x (caddr t)))
                           (else (or (aparece? x (car t)) (aparece? x (cadr t)))))))
                 (ligada?
                   (lambda (x t)
                     (cond ((symbol? t) #f)
                           ((eq? (car t) 'λ)
                            (if (eq? (cadr t) x)
                                (aparece? x (caddr t))
                                (ligada? x (caddr t))))
                           (else (or (ligada? x (car t)) (ligada? x (cadr t))))))))
          (ligada? 'x termino-1))
        #t)
(probar "termino-2 es un término"
        (letrec ((termino?
                   (lambda (t)
                     (cond ((symbol? t) (not (eq? t 'λ)))
                           ((and (list? t) (= (length t) 3) (eq? (car t) 'λ))
                            (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ))
                                 (termino? (caddr t))))
                           ((and (list? t) (= (length t) 2))
                            (and (termino? (car t)) (termino? (cadr t))))
                           (else #f)))))
          (termino? termino-2))
        #t)
(probar "termino-2 tiene una x libre"
        (letrec ((libre?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ)
                            (and (not (eq? (cadr t) x)) (libre? x (caddr t))))
                           (else (or (libre? x (car t)) (libre? x (cadr t))))))))
          (libre? 'x termino-2))
        #t)
(probar "termino-2 tiene una x ligada"
        (letrec ((aparece?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ) (aparece? x (caddr t)))
                           (else (or (aparece? x (car t)) (aparece? x (cadr t)))))))
                 (ligada?
                   (lambda (x t)
                     (cond ((symbol? t) #f)
                           ((eq? (car t) 'λ)
                            (if (eq? (cadr t) x)
                                (aparece? x (caddr t))
                                (ligada? x (caddr t))))
                           (else (or (ligada? x (car t)) (ligada? x (cadr t))))))))
          (ligada? 'x termino-2))
        #t)
(probar "termino-3 es un término"
        (letrec ((termino?
                   (lambda (t)
                     (cond ((symbol? t) (not (eq? t 'λ)))
                           ((and (list? t) (= (length t) 3) (eq? (car t) 'λ))
                            (and (symbol? (cadr t)) (not (eq? (cadr t) 'λ))
                                 (termino? (caddr t))))
                           ((and (list? t) (= (length t) 2))
                            (and (termino? (car t)) (termino? (cadr t))))
                           (else #f)))))
          (termino? termino-3))
        #t)
(probar "termino-3 tiene una x libre"
        (letrec ((libre?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ)
                            (and (not (eq? (cadr t) x)) (libre? x (caddr t))))
                           (else (or (libre? x (car t)) (libre? x (cadr t))))))))
          (libre? 'x termino-3))
        #t)
(probar "termino-3 tiene una x ligada"
        (letrec ((aparece?
                   (lambda (x t)
                     (cond ((symbol? t) (eq? t x))
                           ((eq? (car t) 'λ) (aparece? x (caddr t)))
                           (else (or (aparece? x (car t)) (aparece? x (cadr t)))))))
                 (ligada?
                   (lambda (x t)
                     (cond ((symbol? t) #f)
                           ((eq? (car t) 'λ)
                            (if (eq? (cadr t) x)
                                (aparece? x (caddr t))
                                (ligada? x (caddr t))))
                           (else (or (ligada? x (car t)) (ligada? x (cadr t))))))))
          (ligada? 'x termino-3))
        #t)
(probar "termino-1 y termino-2 son distintos" (equal? termino-1 termino-2) #f)
(probar "termino-1 y termino-3 son distintos" (equal? termino-1 termino-3) #f)
(probar "termino-2 y termino-3 son distintos" (equal? termino-2 termino-3) #f)
