; fuentes: COMP210-S03-HW2-1
;;; propuesto
; Un parque cobra la entrada por persona según el tamaño del grupo: de 1 a
; 4 personas, $5000 cada una; de 5 a 9, $4500; de 10 a 19, $4000; y desde
; 20, $3500.
; 1. precio-por-persona recibe la cantidad de personas del grupo.
(define (precio-por-persona personas)
  ...)
; 2. precio-del-grupo devuelve lo que paga el grupo entero.
(define (precio-del-grupo personas)
  ...)
;;; solucion
(define (precio-por-persona personas)
  (cond ((< personas 5) 5000)
        ((< personas 10) 4500)
        ((< personas 20) 4000)
        (else 3500)))

(define (precio-del-grupo personas)
  (* personas (precio-por-persona personas)))
;;; pruebas
(probar "1 persona" (precio-por-persona 1) 5000)
(probar "4 personas" (precio-por-persona 4) 5000)
(probar "5 personas" (precio-por-persona 5) 4500)
(probar "10 personas" (precio-por-persona 10) 4000)
(probar "19 personas" (precio-por-persona 19) 4000)
(probar "20 personas" (precio-por-persona 20) 3500)
(probar "grupo de 4" (precio-del-grupo 4) 20000)
(probar "grupo de 5" (precio-del-grupo 5) 22500)
(probar "grupo de 30" (precio-del-grupo 30) 105000)
