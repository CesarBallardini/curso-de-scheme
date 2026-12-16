;;; prolog-sintaxis.scm -- Prolog text to the clause lists of prolog.scm.
;;;
;;; Version 2 of the Part IV Prolog writes programs in Prolog syntax; this
;;; parser turns the text into exactly the data that version 1 takes, so
;;; version 1 runs it unchanged.  Every read macro of the spike (Hoot and
;;; Racket) calls it; it is plain R7RS-small: read-char and peek-char on a
;;; port, and `error` for a syntax error.
;;;
;;; The subset
;;;   clause    head.   or   head :- goal, goal, ... .
;;;   query     ?- goal, goal, ... .
;;;   term      atom, Variable, _, integer, f(term, ...), [], [t, ...],
;;;             [t, ... | tail]
;;;   atom      a lowercase-initial identifier (letters, digits, _), or a
;;;             run of the symbol characters + - * / \ ^ < > = ~ : . ? @ # & $
;;;             (so =(X, Y) works); no quoted atoms
;;;   comment   % to the end of the line
;;;   operators only :- and , (no infix =, no arithmetic)
;;;
;;; The translation
;;;   padre(juan, maria).                 ((padre juan maria))
;;;   abuelo(X, Z) :- padre(X, Y), ...    ((abuelo ?x ?z) (padre ?x ?y) ...)
;;;   ?- abuelo(juan, Q).                 (?- (abuelo juan ?q))
;;;   [a, b | T]   []   _                 (a b . ?t)   ()   ?_
;;;
;;; Names are folded to lowercase, so the result is the same data an R5RS
;;; reader, which folds case, makes of version 1's text: X becomes ?x, and
;;; the uppercase initial is what makes it a variable.  Two names of one
;;; program that differ only in case (Xs and XS) are a syntax error.
;;;
;;; Public procedures
;;;   (programa-de-texto texto)        the items (clauses and queries) of a
;;;                                    string of Prolog text
;;;   (programa-hasta-llave puerto)    the items up to a closing }, which is
;;;                                    consumed
;;;   (lectura-de-prolog caracter puerto)
;;;       a #p reader extension: reads "rolog{ ... }" after #p and returns
;;;       (quote items); caracter is the p (Guile's read-hash-extend
;;;       convention: the procedure receives the character and the port).

;;; Characters ----------------------------------------------------------------

(define (caracter-de-simbolo? c)
  (and (char? c)
       (memv c '(#\+ #\- #\* #\/ #\\ #\^ #\< #\> #\= #\~ #\: #\. #\? #\@ #\#
                 #\& #\$))
       #t))

(define (caracter-de-nombre? c)
  (and (char? c)
       (or (char-alphabetic? c) (char-numeric? c) (char=? c #\_))))

(define (separador? c)
  (or (eof-object? c) (char-whitespace? c) (memv c '(#\% #\}))))

;;; Tokens --------------------------------------------------------------------
;;; A token is a pair (kind . text): kind is one of atomo, variable, numero,
;;; simbolo (a run of symbol characters), punto (the end of a clause),
;;; signo (one of ( ) [ ] , |), cierre (}) and fin (end of input).

(define (texto-mientras puerto aceptable?)
  (let juntar ((caracteres '()))
    (if (let ((c (peek-char puerto))) (and (char? c) (aceptable? c)))
        (juntar (cons (read-char puerto) caracteres))
        (list->string (reverse caracteres)))))

(define (comentario-saltado puerto)
  (let saltar ()
    (let ((c (read-char puerto)))
      (cond ((not (or (eof-object? c) (char=? c #\newline)))
             (saltar))))))

(define (token-leido puerto)
  (let ((c (peek-char puerto)))
    (cond ((eof-object? c) (cons 'fin "fin del texto"))
          ((char-whitespace? c) (read-char puerto) (token-leido puerto))
          ((char=? c #\%) (comentario-saltado puerto) (token-leido puerto))
          ((char=? c #\}) (read-char puerto) (cons 'cierre "}"))
          ((memv c '(#\( #\) #\[ #\] #\, #\|))
           (read-char puerto)
           (cons 'signo (string c)))
          ((char-numeric? c)
           (cons 'numero (texto-mientras puerto char-numeric?)))
          ((or (char-upper-case? c) (char=? c #\_))
           (cons 'variable (texto-mientras puerto caracter-de-nombre?)))
          ((char-alphabetic? c)
           (cons 'atomo (texto-mientras puerto caracter-de-nombre?)))
          ((caracter-de-simbolo? c)
           (let ((texto (texto-mientras puerto caracter-de-simbolo?)))
             (cond ((and (string=? texto ".") (separador? (peek-char puerto)))
                    (cons 'punto "."))
                   ((and (string=? texto "-") (char? (peek-char puerto))
                         (char-numeric? (peek-char puerto)))
                    (cons 'numero
                          (string-append "-" (texto-mientras puerto char-numeric?))))
                   (else (cons 'simbolo texto)))))
          (else (error "prolog: caracter no admitido" c)))))

;; A tokenizer with one token of lookahead: (lexico 'mirar) returns the next
;; token, (lexico 'tomar) returns it and moves past it.
(define (analizador-lexico puerto)
  (let ((siguiente #f))
    (lambda (pedido)
      (cond ((not siguiente) (set! siguiente (token-leido puerto))))
      (let ((token siguiente))
        (cond ((eq? pedido 'tomar) (set! siguiente #f)))
        token))))

;;; Names ---------------------------------------------------------------------
;;; Folded to lowercase; the registry remembers every original spelling by
;;; its folded form, so that Xs and XS are reported instead of merged.

(define (registro-de-nombres)
  (let ((vistos '()))
    (lambda (texto)
      (let* ((plegado (minusculas texto))
             (anterior (assoc plegado vistos)))
        (cond ((not anterior) (set! vistos (cons (cons plegado texto) vistos)))
              ((not (string=? (cdr anterior) texto))
               (error "prolog: nombres que solo difieren en mayusculas"
                      (cdr anterior) texto)))
        plegado))))

(define (minusculas texto)
  (list->string (map char-downcase (string->list texto))))

;;; Parser --------------------------------------------------------------------

(define (token-es? token tipo texto)
  (and (eq? (car token) tipo) (string=? (cdr token) texto)))

(define (esperado lexico tipo texto)
  (let ((token (lexico 'tomar)))
    (cond ((not (token-es? token tipo texto))
           (error "prolog: se esperaba" texto (cdr token))))))

;; One term.
(define (termino-leido lexico nombre)
  (let ((token (lexico 'tomar)))
    (case (car token)
      ((numero) (string->number (cdr token)))
      ((variable)
       (if (string=? (cdr token) "_")
           '?_
           (string->symbol (nombre (string-append "?" (cdr token))))))
      ((atomo simbolo)
       (let ((functor (string->symbol (nombre (cdr token)))))
         (if (token-es? (lexico 'mirar) 'signo "(")
             (begin (lexico 'tomar)
                    (let ((argumentos (terminos-leidos lexico nombre)))
                      (esperado lexico 'signo ")")
                      (cons functor argumentos)))
             functor)))
      ((signo)
       (if (string=? (cdr token) "[")
           (lista-leida lexico nombre)
           (error "prolog: signo inesperado" (cdr token))))
      (else (error "prolog: se esperaba un termino y llego" (cdr token))))))

;; One or more terms separated by commas.
(define (terminos-leidos lexico nombre)
  (let ((primero (termino-leido lexico nombre)))
    (if (token-es? (lexico 'mirar) 'signo ",")
        (begin (lexico 'tomar)
               (cons primero (terminos-leidos lexico nombre)))
        (list primero))))

;; After [ : [], [t, ...] or [t, ... | cola].
(define (lista-leida lexico nombre)
  (if (token-es? (lexico 'mirar) 'signo "]")
      (begin (lexico 'tomar) '())
      (let* ((elementos (terminos-leidos lexico nombre))
             (cola (if (token-es? (lexico 'mirar) 'signo "|")
                       (begin (lexico 'tomar) (termino-leido lexico nombre))
                       '())))
        (esperado lexico 'signo "]")
        (append elementos cola))))

;; One clause or query, up to its final dot.
(define (elemento-leido lexico nombre)
  (if (token-es? (lexico 'mirar) 'simbolo "?-")
      (begin (lexico 'tomar)
             (let ((metas (terminos-leidos lexico nombre)))
               (esperado lexico 'punto ".")
               (cons '?- metas)))
      (let* ((cabeza (termino-leido lexico nombre))
             (cuerpo (if (token-es? (lexico 'mirar) 'simbolo ":-")
                         (begin (lexico 'tomar) (terminos-leidos lexico nombre))
                         '())))
        (esperado lexico 'punto ".")
        (cons cabeza cuerpo))))

;; The items up to the token of kind `final` (fin or cierre), consumed.
(define (programa-leido puerto final)
  (let ((lexico (analizador-lexico puerto))
        (nombre (registro-de-nombres)))
    (let leer ()
      (let ((token (lexico 'mirar)))
        (cond ((eq? (car token) final) (lexico 'tomar) '())
              ((memq (car token) '(fin cierre))
               (error "prolog: el programa termina antes de tiempo"))
              (else (let ((elemento (elemento-leido lexico nombre)))
                      (cons elemento (leer)))))))))

(define (programa-de-texto texto)
  (programa-leido (open-input-string texto) 'fin))

(define (programa-hasta-llave puerto)
  (programa-leido puerto 'cierre))

;;; The read macro ------------------------------------------------------------

(define (lectura-de-prolog caracter puerto)
  (let ((resto (texto-mientras puerto char-alphabetic?)))
    (if (and (char=? caracter #\p) (string=? resto "rolog")
             (eqv? (read-char puerto) #\{))
        (list 'quote (programa-hasta-llave puerto))
        (error "prolog: se esperaba #prolog{" (string caracter) resto))))
