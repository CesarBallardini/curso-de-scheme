; fuentes: HtDP2e-ej-264
;;; propuesto
; La traza de (maximo-de-lista '(3 9 4)) por sustitución. Cada ... es un
; solo paso: reemplazar una llamada por su cuerpo, un let por su cuerpo con
; el valor de su variable, o un if por la rama elegida.
(define (maximo-de-lista l)
  (if (null? (cdr l))
      (car l)
      (let ((resto (maximo-de-lista (cdr l))))
        (if (> (car l) resto)
            (car l)
            resto))))
(define pasos
  '((maximo-de-lista '(3 9 4))
    (let ((resto (maximo-de-lista '(9 4)))) (if (> 3 resto) 3 resto))
    ...
    ...
    ...
    ...
    (let ((resto 9)) (if (> 3 resto) 3 resto))
    ...
    ...
    9))
;;; solucion
(define (maximo-de-lista l)
  (if (null? (cdr l))
      (car l)
      (let ((resto (maximo-de-lista (cdr l))))
        (if (> (car l) resto)
            (car l)
            resto))))
(define pasos
  '((maximo-de-lista '(3 9 4))
    (let ((resto (maximo-de-lista '(9 4)))) (if (> 3 resto) 3 resto))
    (let ((resto (let ((resto (maximo-de-lista '(4)))) (if (> 9 resto) 9 resto)))) (if (> 3 resto) 3 resto))
    (let ((resto (let ((resto 4)) (if (> 9 resto) 9 resto)))) (if (> 3 resto) 3 resto))
    (let ((resto (if (> 9 4) 9 4))) (if (> 3 resto) 3 resto))
    (let ((resto (if #t 9 4))) (if (> 3 resto) 3 resto))
    (let ((resto 9)) (if (> 3 resto) 3 resto))
    (if (> 3 9) 3 9)
    (if #f 3 9)
    9))
;;; pruebas
(probar "son diez expresiones" (length pasos) 10)
(probar "el paso 3" (list-ref pasos 2) '(let ((resto (let ((resto (maximo-de-lista '(4)))) (if (> 9 resto) 9 resto)))) (if (> 3 resto) 3 resto)))
(probar "el paso 4" (list-ref pasos 3) '(let ((resto (let ((resto 4)) (if (> 9 resto) 9 resto)))) (if (> 3 resto) 3 resto)))
(probar "el paso 5" (list-ref pasos 4) '(let ((resto (if (> 9 4) 9 4))) (if (> 3 resto) 3 resto)))
(probar "el paso 6" (list-ref pasos 5) '(let ((resto (if #t 9 4))) (if (> 3 resto) 3 resto)))
(probar "el paso 8" (list-ref pasos 7) '(if (> 3 9) 3 9))
(probar "el paso 9" (list-ref pasos 8) '(if #f 3 9))
(probar "el último paso es el valor" (list-ref pasos 9) 9)
(probar "el valor es el de la llamada" (maximo-de-lista '(3 9 4)) 9)
