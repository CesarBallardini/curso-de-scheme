; fuentes: CA-ej-verbalize-list
;;; propuesto
; enumeracion: la cadena que nombra las palabras de una lista como en una
; frase: comas entre ellas y «y» entre las dos últimas. Si la lista está
; vacía, la palabra de reemplazo.
; (enumeracion '("pan" "queso" "vino") "nada") ; ⇒ "pan, queso y vino"
; (enumeracion '() "nada") ; ⇒ "nada"

; firma: (lista-de cadena) cadena -> cadena
(define (enumeracion palabras reemplazo)
  ...)
;;; solucion
; Una lista no vacía: una palabra sola, dos unidas con «y», o la primera,
; una coma y la enumeración del resto.
; firma: (lista-no-vacia-de cadena) -> cadena
(define (enumeracion-no-vacia palabras)
  (cond ((null? (cdr palabras)) (car palabras))
        ((null? (cdr (cdr palabras)))
         (string-append (car palabras) " y " (car (cdr palabras))))
        (else (string-append (car palabras) ", "
                             (enumeracion-no-vacia (cdr palabras))))))

; firma: (lista-de cadena) cadena -> cadena
(define (enumeracion palabras reemplazo)
  (if (null? palabras)
      reemplazo
      (enumeracion-no-vacia palabras)))
;;; pruebas
(probar "tres" (enumeracion '("pan" "queso" "vino") "nada") "pan, queso y vino")
(probar "ninguna" (enumeracion '() "nada") "nada")
(probar "una" (enumeracion '("mate") "nada") "mate")
(probar "dos" (enumeracion '("mate" "bizcochos") "nada") "mate y bizcochos")
(probar "cinco" (enumeracion '("a" "b" "c" "d" "e") "") "a, b, c, d y e")
(probar "otro reemplazo" (enumeracion '() "ninguna fruta") "ninguna fruta")
