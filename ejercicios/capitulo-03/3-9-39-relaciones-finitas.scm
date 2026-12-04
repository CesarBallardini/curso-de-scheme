; fuentes: ML-4.92, DP-5.2-4, DP-5.2-5
;;; propuesto
; Una relación es un conjunto de pares (a . b), como en el ejemplo
; 3-9-relaciones. Escribir sus operaciones:
; imagen-de: los segundos de los pares cuyo primero es x, en el orden de
; la relación.
; dominio-de-relacion: los primeros de los pares, sin repetir, en el
; orden en que aparecen por primera vez.
; compuesta: los pares (a . c) tales que a se relaciona con algún b en
; r, y ese b con c en s; sin repetir, en el orden de los pares de r y,
; para cada uno, en el orden de s.
; vinculados?: si x se relaciona con y, o y con x: el orden no importa.
; simetrica?: si el invertido de cada par también está en la relación.
; cierre-simetrico: la relación con los invertidos de sus pares, sin
; repetir, en cualquier orden.
; Ya están escritas: pertenece? (3.2), primeros-de-cada-una y sin-todos
; (3.5), sin-repetidos (3-8-01), subconjunto? y union (3.8), y
; par-invertido e inversa (ejemplo 3-9-relaciones).
; (imagen-de 'rosario vuelos) ; ⇒ (cordoba mendoza)
; (compuesta vuelos vuelos)
; ; ⇒ ((rosario . salta) (parana . cordoba) (parana . mendoza) (parana . salta))
; (vinculados? 'tito 'lola socios) ; ⇒ #t

; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (par-de a b) -> (par-de b a)
(define (par-invertido par)
  (cons (cdr par) (car par)))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

; Los vuelos directos de una aerolínea.
(define vuelos
  '((rosario . cordoba) (rosario . mendoza) (parana . rosario)
    (cordoba . salta) (mendoza . salta) (parana . cordoba)))

; Quiénes son socios en un negocio: cada pareja aparece una sola vez.
(define socios '((lola . tito) (nora . pedro)))

; firma: a (relacion-de a b) -> (lista-de b)
(define (imagen-de x rel)
  ...)

; firma: (relacion-de a b) -> (conjunto-de a)
(define (dominio-de-relacion rel)
  ...)

; firma: (relacion-de a b) (relacion-de b c) -> (relacion-de a c)
(define (compuesta r s)
  ...)

; firma: a a (relacion-de a a) -> booleano
(define (vinculados? x y rel)
  ...)

; firma: (relacion-de a a) -> booleano
(define (simetrica? rel)
  ...)

; firma: (relacion-de a a) -> (relacion-de a a)
(define (cierre-simetrico rel)
  ...)
;;; solucion
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (par-de a b) -> (par-de b a)
(define (par-invertido par)
  (cons (cdr par) (car par)))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

(define vuelos
  '((rosario . cordoba) (rosario . mendoza) (parana . rosario)
    (cordoba . salta) (mendoza . salta) (parana . cordoba)))

(define socios '((lola . tito) (nora . pedro)))

; El molde «filtrar» y «transformar» a la vez: de los pares de x, el
; segundo. Si la relación es una función, la imagen tiene a lo sumo un
; elemento, el que da valor-de.
; firma: a (relacion-de a b) -> (lista-de b)
(define (imagen-de x rel)
  (cond ((null? rel) '())
        ((equal? (car (car rel)) x)
         (cons (cdr (car rel)) (imagen-de x (cdr rel))))
        (else (imagen-de x (cdr rel)))))

; firma: (relacion-de a b) -> (conjunto-de a)
(define (dominio-de-relacion rel)
  (sin-repetidos (primeros-de-cada-una rel)))

; pares-con: el par (a . c) de cada c de la lista.
; firma: a (lista-de c) -> (relacion-de a c)
(define (pares-con a cs)
  (if (null? cs)
      '()
      (cons (cons a (car cs)) (pares-con a (cdr cs)))))

; Para el par (a . b) de r, los c son la imagen de b en s.
; firma: (relacion-de a b) (relacion-de b c) -> (lista-de (par-de a c))
(define (compuesta-con-repetidos r s)
  (if (null? r)
      '()
      (append (pares-con (car (car r)) (imagen-de (cdr (car r)) s))
              (compuesta-con-repetidos (cdr r) s))))

; firma: (relacion-de a b) (relacion-de b c) -> (relacion-de a c)
(define (compuesta r s)
  (sin-repetidos (compuesta-con-repetidos r s)))

; La tabla tiene solo los casos verdaderos; cualquier otro par es falso.
; firma: a a (relacion-de a a) -> booleano
(define (vinculados? x y rel)
  (or (pertenece? (cons x y) rel)
      (pertenece? (cons y x) rel)))

; Cada par invertido está en la relación: la inversa está incluida.
; firma: (relacion-de a a) -> booleano
(define (simetrica? rel)
  (subconjunto? (inversa rel) rel))

; firma: (relacion-de a a) -> (relacion-de a a)
(define (cierre-simetrico rel)
  (union rel (inversa rel)))
;;; alternativa con-el-cierre
; firma: a (lista-de a) -> booleano
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

; firma: (lista-de (par-de a b)) -> (lista-de a)
(define (primeros-de-cada-una l)
  (if (null? l)
      '()
      (cons (car (car l))
            (primeros-de-cada-una (cdr l)))))

; firma: a (lista-de a) -> (lista-de a)
(define (sin-todos x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (sin-todos x (cdr l)))
        (else (cons (car l) (sin-todos x (cdr l))))))

; firma: (lista-de a) -> (conjunto-de a)
(define (sin-repetidos l)
  (if (null? l)
      '()
      (cons (car l)
            (sin-repetidos (sin-todos (car l) (cdr l))))))

; firma: (conjunto-de a) (conjunto-de a) -> booleano
(define (subconjunto? a b)
  (cond ((null? a) #t)
        ((pertenece? (car a) b) (subconjunto? (cdr a) b))
        (else #f)))

; firma: (conjunto-de a) (conjunto-de a) -> (conjunto-de a)
(define (union a b)
  (cond ((null? a) b)
        ((pertenece? (car a) b) (union (cdr a) b))
        (else (cons (car a) (union (cdr a) b)))))

; firma: (par-de a b) -> (par-de b a)
(define (par-invertido par)
  (cons (cdr par) (car par)))

; firma: (relacion-de a b) -> (relacion-de b a)
(define (inversa rel)
  (if (null? rel)
      '()
      (cons (cons (cdr (car rel)) (car (car rel)))
            (inversa (cdr rel)))))

(define vuelos
  '((rosario . cordoba) (rosario . mendoza) (parana . rosario)
    (cordoba . salta) (mendoza . salta) (parana . cordoba)))

(define socios '((lola . tito) (nora . pedro)))

; firma: a (relacion-de a b) -> (lista-de b)
(define (imagen-de x rel)
  (cond ((null? rel) '())
        ((equal? (car (car rel)) x)
         (cons (cdr (car rel)) (imagen-de x (cdr rel))))
        (else (imagen-de x (cdr rel)))))

; firma: (relacion-de a b) -> (conjunto-de a)
(define (dominio-de-relacion rel)
  (sin-repetidos (primeros-de-cada-una rel)))

; Sin append: los pares de a van delante de resto, como pares-delante
; en el ejercicio 3-8-23.
; firma: a (lista-de c) (lista-de (par-de a c)) -> (lista-de (par-de a c))
(define (pares-delante a cs resto)
  (if (null? cs)
      resto
      (cons (cons a (car cs)) (pares-delante a (cdr cs) resto))))

; firma: (relacion-de a b) (relacion-de b c) -> (lista-de (par-de a c))
(define (compuesta-con-repetidos r s)
  (if (null? r)
      '()
      (pares-delante (car (car r))
                     (imagen-de (cdr (car r)) s)
                     (compuesta-con-repetidos (cdr r) s))))

; firma: (relacion-de a b) (relacion-de b c) -> (relacion-de a c)
(define (compuesta r s)
  (sin-repetidos (compuesta-con-repetidos r s)))

; firma: (relacion-de a a) -> (relacion-de a a)
(define (cierre-simetrico rel)
  (union rel (inversa rel)))

; En el cierre simétrico están los pares en los dos órdenes.
; firma: a a (relacion-de a a) -> booleano
(define (vinculados? x y rel)
  (pertenece? (cons x y) (cierre-simetrico rel)))

; Recorre los pares: cada uno tiene que tener su invertido.
; firma: (relacion-de a a) -> booleano
(define (simetrica-sobre? pares rel)
  (or (null? pares)
      (and (pertenece? (par-invertido (car pares)) rel)
           (simetrica-sobre? (cdr pares) rel))))

; firma: (relacion-de a a) -> booleano
(define (simetrica? rel)
  (simetrica-sobre? rel rel))
;;; pruebas
(define (iguales-como-conjuntos? a b)
  (and (subconjunto? a b) (subconjunto? b a)))
(probar "la imagen de un elemento" (imagen-de 'rosario vuelos) '(cordoba mendoza))
(probar "la imagen de uno sin pares" (imagen-de 'salta vuelos) '())
(probar "el dominio, sin repetir" (dominio-de-relacion vuelos) '(rosario parana cordoba mendoza))
(probar "el dominio del vacío" (dominio-de-relacion '()) '())
(probar "vuelos con una escala"
        (compuesta vuelos vuelos)
        '((rosario . salta) (parana . cordoba) (parana . mendoza) (parana . salta)))
(probar "componer con el vacío" (compuesta vuelos '()) '())
(probar "componer dos relaciones distintas"
        (compuesta '((ana . 1) (bruno . 2)) '((1 . uno) (2 . dos) (2 . par)))
        '((ana . uno) (bruno . dos) (bruno . par)))
(probar "la inversa de la compuesta"
        (iguales-como-conjuntos? (inversa (compuesta vuelos vuelos))
                                 (compuesta (inversa vuelos) (inversa vuelos)))
        #t)
(probar "vinculados en el orden de la tabla" (vinculados? 'lola 'tito socios) #t)
(probar "vinculados en el otro orden" (vinculados? 'tito 'lola socios) #t)
(probar "no vinculados" (vinculados? 'lola 'nora socios) #f)
(probar "no es simétrica" (simetrica? socios) #f)
(probar "es simétrica" (simetrica? '((a . b) (c . c) (b . a))) #t)
(probar "el vacío es simétrico" (simetrica? '()) #t)
(probar "el cierre de los socios"
        (iguales-como-conjuntos? (cierre-simetrico socios)
                                 '((lola . tito) (tito . lola) (nora . pedro) (pedro . nora)))
        #t)
(probar "el cierre no repite" (length (cierre-simetrico '((a . b) (b . a) (c . c)))) 3)
(probar "el cierre es simétrico" (simetrica? (cierre-simetrico vuelos)) #t)
