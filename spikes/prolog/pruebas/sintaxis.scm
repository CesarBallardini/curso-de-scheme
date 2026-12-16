; Tests of the parser alone, from strings: no read macro is needed, so this
; file runs in the site's runner as it is (R7RS: open-input-string, error).
; Needs prolog.scm, prolog-sintaxis.scm, ejemplos/v1/*.scm, pruebas/informe.scm
; and a definition of error-de-sintaxis? (pruebas/error-de-sintaxis.scm) before it.

(define casos-sintaxis
  (list
   (list "hecho" (programa-de-texto "padre(juan, maria).")
         '(((padre juan maria))))
   (list "regla"
         (programa-de-texto "abuelo(X, Z) :- padre(X, Y), padre(Y, Z).")
         '(((abuelo ?x ?z) (padre ?x ?y) (padre ?y ?z))))
   (list "consulta" (programa-de-texto "?- abuelo(juan, Q).")
         '((?- (abuelo juan ?q))))
   (list "listas, cola y anonima"
         (programa-de-texto "p([], [a], [a, b | T], [_ | _], [[1, -2]]).")
         '(((p () (a) (a b . ?t) (?_ . ?_) ((1 -2))))))
   (list "atomo sin argumentos, comentario y simbolo"
         (programa-de-texto "% nada\nllueve. ?- llueve, =(X, a).")
         '((llueve) (?- llueve (= ?x a))))
   (list "mayusculas: X es ?x, Resto es ?resto, _Foo es ?_foo"
         (programa-de-texto "q(Resto, X, _Foo).")
         '(((q ?resto ?x ?_foo))))
   (list "familia: los mismos datos que la version 1"
         (programa-de-texto "padre(juan, carlos). padre(juan, jose).
            padre(carlos, ana). padre(jose, pedro). padre(jose, lucia).
            abuelo(X, Z) :- padre(X, Y), padre(Y, Z).")
         familia)
   (list "concatenar: los mismos datos que la version 1"
         (programa-de-texto "concatenar([], L, L).
            concatenar([X | Xs], Ys, [X | Zs]) :- concatenar(Xs, Ys, Zs).")
         concatenacion)
   (list "variable y atomo con la misma letra" (programa-de-texto "p(A, a).")
         (quote (((p ?a a)))))
   (list "error: falta el punto" (error-de-sintaxis? "p(a)") #t)
   (list "error: Xs y XS" (error-de-sintaxis? "p(Xs, XS).") #t)
   (list "error: parentesis sin cerrar" (error-de-sintaxis? "p(a.") #t)))

(informe casos-sintaxis)
