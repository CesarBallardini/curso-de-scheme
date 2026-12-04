; fuentes: 61A-MT1-3.P7b
;;; propuesto
; Una asociación es un tipo abstracto, como en el ejercicio 3-9-02: se
; arma con asociacion y se lee con asociacion-clave y asociacion-valor,
; nunca con car ni cdr. Una tabla es una lista de asociaciones.
; grupo-de-cada-integrante: recibe una tabla que asocia cada grupo con
; la lista de sus integrantes, y devuelve la tabla que asocia cada
; integrante con su grupo, en el orden de los grupos y, dentro de cada
; uno, en el orden de sus integrantes.
; (grupo-de-cada-integrante grupos)
; ; ⇒ ((ana . alfa) (dario . alfa) (bruno . beta) (carla . gamma) (eva . gamma) (fede . gamma))

; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define grupos
  (list (asociacion 'alfa '(ana dario))
        (asociacion 'beta '(bruno))
        (asociacion 'gamma '(carla eva fede))))

; firma: (lista-de (asociacion-de g (lista-de i))) -> (lista-de (asociacion-de i g))
(define (grupo-de-cada-integrante tabla)
  ...)
;;; solucion
; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define grupos
  (list (asociacion 'alfa '(ana dario))
        (asociacion 'beta '(bruno))
        (asociacion 'gamma '(carla eva fede))))

; con-su-grupo: una asociación de cada integrante de la lista con el
; grupo. El molde «transformar».
; firma: g (lista-de i) -> (lista-de (asociacion-de i g))
(define (con-su-grupo grupo integrantes)
  (if (null? integrantes)
      '()
      (cons (asociacion (car integrantes) grupo)
            (con-su-grupo grupo (cdr integrantes)))))

; Las asociaciones del primer grupo, delante de las de los demás.
; firma: (lista-de (asociacion-de g (lista-de i))) -> (lista-de (asociacion-de i g))
(define (grupo-de-cada-integrante tabla)
  (if (null? tabla)
      '()
      (append (con-su-grupo (asociacion-clave (car tabla))
                            (asociacion-valor (car tabla)))
              (grupo-de-cada-integrante (cdr tabla)))))
;;; alternativa sobre-el-resto
; firma: c v -> (asociacion-de c v)
(define (asociacion clave valor)
  (cons clave valor))

; firma: (asociacion-de c v) -> c
(define (asociacion-clave a)
  (car a))

; firma: (asociacion-de c v) -> v
(define (asociacion-valor a)
  (cdr a))

(define grupos
  (list (asociacion 'alfa '(ana dario))
        (asociacion 'beta '(bruno))
        (asociacion 'gamma '(carla eva fede))))

; con-su-grupo-sobre: una asociación de cada integrante con el grupo,
; delante de resto. Es con-su-grupo con resto en lugar de '(): ya no
; hace falta append.
; firma: g (lista-de i) (lista-de (asociacion-de i g)) -> (lista-de (asociacion-de i g))
(define (con-su-grupo-sobre grupo integrantes resto)
  (if (null? integrantes)
      resto
      (cons (asociacion (car integrantes) grupo)
            (con-su-grupo-sobre grupo (cdr integrantes) resto))))

; firma: (lista-de (asociacion-de g (lista-de i))) -> (lista-de (asociacion-de i g))
(define (grupo-de-cada-integrante tabla)
  (if (null? tabla)
      '()
      (con-su-grupo-sobre (asociacion-clave (car tabla))
                          (asociacion-valor (car tabla))
                          (grupo-de-cada-integrante (cdr tabla)))))
;;; pruebas
(probar "tres grupos"
        (grupo-de-cada-integrante grupos)
        '((ana . alfa) (dario . alfa) (bruno . beta) (carla . gamma) (eva . gamma) (fede . gamma)))
(probar "un grupo vacío no aporta nada"
        (grupo-de-cada-integrante (list (asociacion 'delta '()) (asociacion 'beta '(bruno))))
        '((bruno . beta)))
(probar "un solo grupo"
        (grupo-de-cada-integrante (list (asociacion 'sur '(gina hugo))))
        '((gina . sur) (hugo . sur)))
(probar "la tabla vacía" (grupo-de-cada-integrante '()) '())
(probar "el grupo de Eva"
        (cdr (assq 'eva (grupo-de-cada-integrante grupos)))
        'gamma)

; Otra representación de una asociación: una lista de dos elementos.
; Una función que respeta el tipo abstracto sigue andando.
(define (asociacion clave valor) (list clave valor))
(define (asociacion-clave a) (car a))
(define (asociacion-valor a) (car (cdr a)))

(probar "con listas de dos: dos grupos"
        (grupo-de-cada-integrante
         (list (asociacion 'alfa '(ana dario)) (asociacion 'beta '(bruno))))
        (list (asociacion 'ana 'alfa) (asociacion 'dario 'alfa) (asociacion 'bruno 'beta)))
(probar "con listas de dos: un grupo de uno"
        (grupo-de-cada-integrante (list (asociacion 'norte '(ines))))
        (list (asociacion 'ines 'norte)))
