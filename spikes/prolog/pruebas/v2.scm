; Tests of version 2: the programs of ejemplos/v2/, written in Prolog syntax
; inside #prolog{ ... }, must be the same data as those of ejemplos/v1/, and
; version 1 must answer their queries.  Needs a mechanism that reads
; #prolog{ ... }, prolog.scm, ejemplos/v1/*.scm, ejemplos/v2/*.scm and
; pruebas/informe.scm before it.

(define casos-v2
  (list
   (list "familia" familia-prolog familia)
   (list "concatenar" concatenacion-prolog concatenacion)
   (list "miembro" pertenencia-prolog pertenencia)
   (list "rutas" rutas-prolog rutas)
   (list "p99" p99-prolog p99)
   (list "nietos de juan, desde la sintaxis de Prolog"
         (respuestas '((abuelo juan ?q)) familia-prolog)
         '(((?q . ana)) ((?q . pedro)) ((?q . lucia))))
   (list "particiones, desde la sintaxis de Prolog"
         (length (respuestas '((concatenar ?x ?y (a b c d))) concatenacion-prolog))
         5)
   (list "un programa con sus consultas"
         (resultados 10 programa-con-consultas)
         '((((?nieto . ana))) () (((?a . a) (?b . b)))))))

(informe casos-v2)
