; A small benchmark, run after prolog.scm and ejemplos/v1/concatenar.scm:
; naive reverse of a 30-element list (496 resolution steps), 20 times, and
; every split of a 200-element list (201 answers).  The value shown is a
; check, not a time: the drivers time the whole run.
(define nrev
  (append concatenacion
          '(((nrev () ()))
            ((nrev (?x . ?xs) ?r) (nrev ?xs ?rs) (concatenar ?rs (?x) ?r)))))

(define (enteros desde hasta)
  (if (> desde hasta) '() (cons desde (enteros (+ desde 1) hasta))))

(define (repetido n consulta programa)
  (let repetir ((i 1) (ultima '()))
    (if (> i n)
        ultima
        (repetir (+ i 1) (respuestas consulta programa)))))

(define medida
  (list (cdr (car (car (repetido 20 (list (list 'nrev (enteros 1 30) '?r)) nrev))))
        (length (respuestas (list (list 'concatenar '?x '?y (enteros 1 200)))
                            concatenacion))))
(display medida)
(newline)
