; fuentes: CS3-fa04-mt1-P4a
;;; propuesto
; Una frase es una lista de símbolos, con el sujeto primero y el verbo
; después: (yo odio los lunes). replica contesta con el sentido contrario:
; empieza con (pero otros), sigue con el verbo opuesto y termina con el resto
; de la frase, sin cambios.
; (replica '(yo odio los lunes)) ; ⇒ (pero otros aman los lunes)
; concatenada y opuesto ya están escritas. Completar los tres huecos.

; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; opuesto: el verbo de sentido contrario, contestado a otra persona.
; firma: simbolo -> simbolo
(define (opuesto verbo)
  (cond ((eq? verbo 'odio) 'aman)
        ((eq? verbo 'amo) 'odian)
        ((eq? verbo 'quiero) 'rechazan)
        ((eq? verbo 'rechazo) 'quieren)
        (else verbo)))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (replica frase)
  (concatenada ...
               (cons ... ...)))
;;; solucion
; firma: (lista-de a) (lista-de a) -> (lista-de a)
(define (concatenada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada (cdr l1) l2))))

; firma: simbolo -> simbolo
(define (opuesto verbo)
  (cond ((eq? verbo 'odio) 'aman)
        ((eq? verbo 'amo) 'odian)
        ((eq? verbo 'quiero) 'rechazan)
        ((eq? verbo 'rechazo) 'quieren)
        (else verbo)))

; firma: (lista-de simbolo) -> (lista-de simbolo)
(define (replica frase)
  (concatenada '(pero otros)
               (cons (opuesto (car (cdr frase))) (cdr (cdr frase)))))
;;; pruebas
(probar "odio" (replica '(yo odio los lunes)) '(pero otros aman los lunes))
(probar "amo" (replica '(yo amo el invierno)) '(pero otros odian el invierno))
(probar "quiero" (replica '(yo quiero otra tarea)) '(pero otros rechazan otra tarea))
(probar "un verbo que no está en la tabla"
        (replica '(yo como fideos))
        '(pero otros como fideos))
(probar "una frase de dos palabras" (replica '(yo rechazo)) '(pero otros quieren))
