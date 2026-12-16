; Tests of version 1, as (description obtained expected) cases.  The
; drivers (run-racket.sh, run-hoot.mjs) put prolog.scm, ejemplos/v1/*.scm
; and pruebas/informe.scm before it.

(define casos-v1
  (list
   ;; Unification.
   (list "unificacion liga una variable"
         (unificacion '(f ?x b) '(f a ?y) '()) '((?y . b) (?x . a)))
   (list "unificacion falla con atomos distintos"
         (unificacion '(f a) '(f b) '()) #f)
   (list "occurs check: ?x no unifica con (f ?x)"
         (unificacion '?x '(f ?x) '()) #f)
   (list "occurs check a traves de una cadena"
         (unificacion '(g ?x ?y) '(g ?y (h ?x)) '()) #f)
   (list "renombrada: variables con sufijo, cada ?_ distinta"
         (renombrada '((p ?x ?_) (q ?_ ?x)) 7)
         '((p ?x.7 ?_.7.0) (q ?_.7.1 ?x.7)))
   ;; Family, both ways.
   (list "nietos de juan"
         (respuestas '((abuelo juan ?q)) familia)
         '(((?q . ana)) ((?q . pedro)) ((?q . lucia))))
   (list "abuelo de lucia"
         (respuestas '((abuelo ?a lucia)) familia) '(((?a . juan))))
   (list "consulta sin variables que se cumple"
         (respuestas '((padre juan jose)) familia) '(()))
   (list "consulta sin variables que no se cumple"
         (respuestas '((padre ana juan)) familia) '())
   (list "conjuncion con variable compartida"
         (respuestas '((padre ?p ?h) (padre ?h lucia)) familia)
         '(((?p . juan) (?h . jose))))
   ;; concatenar, forwards and backwards.
   (list "concatenar hacia adelante"
         (respuestas '((concatenar (a b) (c d) ?r)) concatenacion)
         '(((?r a b c d))))
   (list "concatenar hacia atras: todas las particiones"
         (respuestas '((concatenar ?x ?y (a b c))) concatenacion)
         '(((?x) (?y a b c)) ((?x a) (?y b c))
           ((?x a b) (?y c)) ((?x a b c) (?y))))
   (list "concatenar: el prefijo que falta"
         (respuestas '((concatenar ?x (c) (a b c))) concatenacion)
         '(((?x a b))))
   ;; miembro, including an infinite search cut short.
   (list "miembro enumera"
         (respuestas '((miembro ?x (a b c))) pertenencia)
         '(((?x . a)) ((?x . b)) ((?x . c))))
   (list "miembro comprueba"
         (respuestas '((miembro d (a b c))) pertenencia) '())
   (list "miembro genera listas: busqueda infinita, primeras 2"
         (primeras-respuestas 2 '((miembro a ?l)) pertenencia)
         '(((?l a . ?_.1.0)) ((?l ?_.1.0 a . ?_.2.0))))
   (list "= unifica"
         (respuestas '((= (?x b) (a ?y))) '()) '(((?x . a) (?y . b))))
   ;; Roads.
   (list "ciudades alcanzables desde arad"
         (respuestas '((camino arad ?d)) rutas)
         '(((?d . zerind)) ((?d . sibiu)) ((?d . timisoara))
           ((?d . oradea)) ((?d . sibiu))))
   (list "desde donde se llega a sibiu"
         (respuestas '((camino ?o sibiu)) rutas)
         '(((?o . arad)) ((?o . oradea)) ((?o . arad)) ((?o . zerind))))
   (list "recorridos de arad a sibiu"
         (respuestas '((recorrido arad sibiu ?r)) rutas)
         '(((?r arad sibiu)) ((?r arad zerind oradea sibiu))))
   ;; P-99.
   (list "P01 ultimo"
         (respuestas '((ultimo (a b c d) ?u)) p99) '(((?u . d))))
   (list "P05 reversa"
         (respuestas '((reversa (a b c) ?r)) p99) '(((?r c b a))))
   (list "P05 reversa al reves, primera respuesta"
         (primeras-respuestas 1 '((reversa ?l (a b))) p99) '(((?l b a))))
   ;; A program with queries.
   (list "resultados de un programa con consultas"
         (resultados 5 (append familia '((?- (abuelo ?a pedro))
                                         (?- (padre lucia ?h)))))
         '((((?a . juan))) ()))))

(informe casos-v1)
