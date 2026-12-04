; fuentes: L99-P49
;;; propuesto
; El código Gray de n bits ordena las 2^n cadenas de n bits de modo que dos
; vecinas difieren en un solo bit. El de n bits se arma con el de n - 1:
; sus cadenas con "0" delante, y después las mismas cadenas en el orden
; inverso, con "1" delante. El de 0 bits tiene una sola cadena, la vacía.
; codigo-gray: el código Gray de n bits, como lista de cadenas.
; antepuesto-a-cada-cadena: s pegada delante de cada cadena de l.
; (antepuesto-a-cada-cadena "1" '("0" "1")) ; ⇒ ("10" "11")
; (codigo-gray 2) ; ⇒ ("00" "01" "11" "10")

; firma: cadena (lista-de cadena) -> (lista-de cadena)
(define (antepuesto-a-cada-cadena s l)
  ...)

; firma: natural -> (lista-de cadena)
(define (codigo-gray n)
  ...)
;;; solucion
; firma: cadena (lista-de cadena) -> (lista-de cadena)
(define (antepuesto-a-cada-cadena s l)
  (if (null? l)
      '()
      (cons (string-append s (car l))
            (antepuesto-a-cada-cadena s (cdr l)))))

; El código de n - 1 bits se usa dos veces: se nombra con let.
; firma: natural -> (lista-de cadena)
(define (codigo-gray n)
  (if (= n 0)
      (list "")
      (let ((anterior (codigo-gray (- n 1))))
        (append (antepuesto-a-cada-cadena "0" anterior)
                (antepuesto-a-cada-cadena "1" (reverse anterior))))))
;;; pruebas
(probar "antepuesto" (antepuesto-a-cada-cadena "1" '("0" "1")) '("10" "11"))
(probar "antepuesto a la vacía" (antepuesto-a-cada-cadena "1" '()) '())
(probar "un bit" (codigo-gray 1) '("0" "1"))
(probar "dos bits" (codigo-gray 2) '("00" "01" "11" "10"))
(probar "tres bits" (codigo-gray 3) '("000" "001" "011" "010" "110" "111" "101" "100"))
(probar "cero bits" (codigo-gray 0) '(""))
(probar "cuántas de cinco bits" (length (codigo-gray 5)) 32)
