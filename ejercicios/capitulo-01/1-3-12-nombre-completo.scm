; fuentes: CS2500-S23-Lab1-8
;;; propuesto
(define nombre "Julio")
(define apellido "Cortazar")
; dos-maneras: el nombre completo escrito de dos maneras, unidas por " o ".
; Con estos datos: "Julio Cortazar o Cortazar, Julio".
(define dos-maneras ...)
;;; solucion
(define nombre "Julio")
(define apellido "Cortazar")
(define dos-maneras
  (string-append nombre " " apellido " o " apellido ", " nombre))
;;; pruebas
(probar "dos-maneras es una cadena" (string? dos-maneras) #t)
(probar "dos-maneras empieza con el nombre"
        (and (>= (string-length dos-maneras) (string-length nombre))
             (string=? (substring dos-maneras 0 (string-length nombre)) nombre))
        #t)
(probar "dos-maneras sigue a las constantes nombre y apellido del bloque"
        (equal? dos-maneras (string-append nombre " " apellido " o " apellido ", " nombre))
        #t)
(probar "con Julio y Cortazar, es la cadena del enunciado"
        (if (and (equal? nombre "Julio") (equal? apellido "Cortazar"))
            (equal? dos-maneras "Julio Cortazar o Cortazar, Julio")
            #t)
        #t)
