; fuentes: HtDP2e-ej-31, CS2500-S23-Lab1-9
;;; propuesto
; Una carta se arma con tres partes, que ya están escritas.
(define (saludo nombre)
  (string-append "Hola, " nombre ". "))
(define (cuerpo nombre apellido)
  (string-append "La familia " apellido " ganó la rifa del club, "
                 nombre ". "))
(define (despedida firma)
  (string-append "Saludos, " firma "."))

; 1. carta recibe el nombre y el apellido de quien la recibe, y la firma,
;    y devuelve la carta entera: las tres partes, una detrás de la otra.
(define (carta nombre apellido firma)
  ...)

; 2. Tres constantes de cadena: la destinataria Marta Ledesma, y la
;    firma «La comisión». carta-para-marta es la carta con esas
;    constantes como argumentos.
(define destinataria ...)
(define apellido ...)
(define firma ...)
(define carta-para-marta ...)
;;; solucion
(define (saludo nombre)
  (string-append "Hola, " nombre ". "))
(define (cuerpo nombre apellido)
  (string-append "La familia " apellido " ganó la rifa del club, "
                 nombre ". "))
(define (despedida firma)
  (string-append "Saludos, " firma "."))

(define (carta nombre apellido firma)
  (string-append (saludo nombre)
                 (cuerpo nombre apellido)
                 (despedida firma)))

(define destinataria "Marta")
(define apellido "Ledesma")
(define firma "La comisión")
(define carta-para-marta (carta destinataria apellido firma))
;;; pruebas
(probar "carta para Ana Pérez, de Luis" (carta "Ana" "Pérez" "Luis") "Hola, Ana. La familia Pérez ganó la rifa del club, Ana. Saludos, Luis.")
(probar "carta para Eva Ruiz, de Juan" (carta "Eva" "Ruiz" "Juan") "Hola, Eva. La familia Ruiz ganó la rifa del club, Eva. Saludos, Juan.")
(probar "las constantes" (list destinataria apellido firma) '("Marta" "Ledesma" "La comisión"))
(probar "carta-para-marta" carta-para-marta "Hola, Marta. La familia Ledesma ganó la rifa del club, Marta. Saludos, La comisión.")
