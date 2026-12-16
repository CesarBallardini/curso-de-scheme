; The test report: each case is (description obtained expected), and passes
; when obtained and expected are equal?.  The report names every failure and
; ends with a count; its value is the number of failures.

(define (informe casos)
  (let recorrer ((casos casos) (fallas 0) (total 0))
    (if (null? casos)
        (begin
          (display total) (display " pruebas, ")
          (display fallas) (display " fallas") (newline)
          fallas)
        (let ((caso (car casos)))
          (if (equal? (cadr caso) (caddr caso))
              (recorrer (cdr casos) fallas (+ total 1))
              (begin
                (display "FALLA ") (display (car caso)) (newline)
                (display "  obtenido: ") (write (cadr caso)) (newline)
                (display "  esperado: ") (write (caddr caso)) (newline)
                (recorrer (cdr casos) (+ fallas 1) (+ total 1))))))))
