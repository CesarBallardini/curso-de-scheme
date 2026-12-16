;;; prolog.scm -- a small Horn-clause interpreter in portable Scheme.
;;;
;;; Version 1 of the Part IV Prolog: standard Scheme only.  The file uses
;;; nothing outside R5RS (no records, no string ports, no `error`, no
;;; call/cc), so it runs unchanged in Hoot (the site's runner) and in
;;; Racket's R5RS.
;;;
;;; Data
;;;   term      a symbol (atom), a number, (), a variable, or a pair of terms.
;;;             Compound terms are lists: padre(juan, maria) is
;;;             (padre juan maria).  Prolog lists are Scheme lists: [a, b | T]
;;;             is (a b . ?t).
;;;   variable  a symbol that starts with ? and has at least one more
;;;             character: ?x, ?resto.  ?_ is the anonymous variable: every
;;;             occurrence is a different variable.
;;;   clause    a list (head goal ...): a fact is (head), a rule
;;;             (head goal1 goal2 ...).
;;;   program   a list of clauses, and optionally queries (?- goal ...).
;;;   query     a list of goals, solved left to right.
;;;   answer    an association list (variable . value), one pair per
;;;             variable of the query, in order of first appearance; the
;;;             values are fully instantiated.  () is the answer of a query
;;;             with no variables that succeeds.
;;;
;;; Public procedures
;;;   (respuestas consulta programa)            every answer (may not end)
;;;   (primeras-respuestas n consulta programa) at most n answers
;;;   (resultados n programa)                   the answers (at most n) to
;;;                                             each (?- ...) of programa
;;;   (unificacion a b sustitucion)             the extended substitution,
;;;                                             or #f
;;;
;;; Built-in goal: (= a b) succeeds when a and b unify.  There is no cut,
;;; no negation, no arithmetic and no assert: see README.md.

;;; Variables -----------------------------------------------------------------

(define (variable? x)
  (and (symbol? x)
       (let ((nombre (symbol->string x)))
         (and (> (string-length nombre) 1)
              (char=? (string-ref nombre 0) #\?)))))

(define (anonima? x)
  (eq? x '?_))

;; Variables whose answer is not shown: ?_ and the ones it is renamed to.
(define (oculta? x)
  (let ((nombre (symbol->string x)))
    (and (> (string-length nombre) 1)
         (char=? (string-ref nombre 1) #\_))))

;;; Substitutions -------------------------------------------------------------
;;; A substitution is an association list of bindings (variable . term).
;;; A bound term may contain variables bound further on, so a variable's
;;; value is found by following the chain (triangular substitution).

;; The term a variable stands for, after following its bindings; any other
;; term is returned as it is.
(define (valor-de termino sustitucion)
  (if (variable? termino)
      (let ((ligadura (assq termino sustitucion)))
        (if ligadura
            (valor-de (cdr ligadura) sustitucion)
            termino))
      termino))

;; Whether variable v occurs in termino under sustitucion (the occurs check).
(define (aparece? v termino sustitucion)
  (let ((t (valor-de termino sustitucion)))
    (cond ((variable? t) (eq? v t))
          ((pair? t) (or (aparece? v (car t) sustitucion)
                         (aparece? v (cdr t) sustitucion)))
          (else #f))))

(define (con-ligadura v termino sustitucion)
  (if (aparece? v termino sustitucion)
      #f
      (cons (cons v termino) sustitucion)))

;; The most general substitution that extends sustitucion and makes a and b
;; equal, or #f when there is none.
(define (unificacion a b sustitucion)
  (let ((a (valor-de a sustitucion))
        (b (valor-de b sustitucion)))
    (cond ((eq? a b) sustitucion)
          ((variable? a) (con-ligadura a b sustitucion))
          ((variable? b) (con-ligadura b a sustitucion))
          ((and (pair? a) (pair? b))
           (let ((s (unificacion (car a) (car b) sustitucion)))
             (and s (unificacion (cdr a) (cdr b) s))))
          ((or (pair? a) (pair? b)) #f)
          ((equal? a b) sustitucion)
          (else #f))))

;; termino with every bound variable replaced by its value, all the way down.
(define (instanciado termino sustitucion)
  (let ((t (valor-de termino sustitucion)))
    (if (pair? t)
        (cons (instanciado (car t) sustitucion)
              (instanciado (cdr t) sustitucion))
        t)))

;;; Renaming apart ------------------------------------------------------------
;;; Each use of a clause gets fresh variables: ?x becomes ?x.7 when the clause
;;; is used at step 7, and the k-th ?_ of it becomes ?_.7.k.  The step number
;;; grows along each branch of the search, so no two uses on one branch
;;; share a variable.

(define (simbolo-con-sufijo v . numeros)
  (string->symbol
   (let pegar ((texto (symbol->string v)) (numeros numeros))
     (if (null? numeros)
         texto
         (pegar (string-append texto "." (number->string (car numeros)))
                (cdr numeros))))))

;; (termino-renombrado . siguiente-k): renames termino at step n; k counts
;; the anonymous variables met so far.
(define (renombrado-desde termino n k)
  (cond ((anonima? termino)
         (cons (simbolo-con-sufijo termino n k) (+ k 1)))
        ((variable? termino)
         (cons (simbolo-con-sufijo termino n) k))
        ((pair? termino)
         (let* ((izquierdo (renombrado-desde (car termino) n k))
                (derecho (renombrado-desde (cdr termino) n (cdr izquierdo))))
           (cons (cons (car izquierdo) (car derecho)) (cdr derecho))))
        (else (cons termino k))))

(define (renombrada clausula n)
  (car (renombrado-desde clausula n 0)))

;;; Resolution ----------------------------------------------------------------
;;; Depth-first search with two continuations:
;;;   exito    (lambda (sustitucion n fracaso) ...) receives a solution, the
;;;            next step number, and the way to ask for the next solution;
;;;   fracaso  (lambda () ...) resumes the search at the last choice point.
;;; Every call below is a tail call: the pending work lives in the
;;; continuations, not on the stack.

;; Whether a clause head can match a goal at all: a cheap test on the
;; predicate name that saves renaming clauses that cannot unify.
(define (cabeza-posible? meta cabeza)
  (not (and (pair? meta) (pair? cabeza)
            (symbol? (car meta)) (symbol? (car cabeza))
            (not (eq? (car meta) (car cabeza))))))

(define (demostracion metas programa sustitucion n exito fracaso)
  (if (null? metas)
      (exito sustitucion n fracaso)
      (let ((meta (valor-de (car metas) sustitucion))
            (resto (cdr metas)))
        (if (and (pair? meta) (eq? (car meta) '=)
                 (pair? (cdr meta)) (pair? (cddr meta)) (null? (cdddr meta)))
            (let ((s (unificacion (cadr meta) (caddr meta) sustitucion)))
              (if s
                  (demostracion resto programa s n exito fracaso)
                  (fracaso)))
            (let probar-clausulas ((clausulas programa))
              (cond ((null? clausulas) (fracaso))
                    ((not (cabeza-posible? meta (car (car clausulas))))
                     (probar-clausulas (cdr clausulas)))
                    (else
                     (let* ((clausula (renombrada (car clausulas) n))
                            (s (unificacion meta (car clausula) sustitucion)))
                       (if s
                           (demostracion (append (cdr clausula) resto)
                                         programa s (+ n 1) exito
                                         (lambda ()
                                           (probar-clausulas (cdr clausulas))))
                           (probar-clausulas (cdr clausulas)))))))))))

;;; Queries and answers -------------------------------------------------------

;; The variables of termino, in order of first appearance, without repeats.
(define (variables-de termino)
  (let recorrer ((t termino) (vistas '()))
    (cond ((variable? t) (if (memq t vistas) vistas (append vistas (list t))))
          ((pair? t) (recorrer (cdr t) (recorrer (car t) vistas)))
          (else vistas))))

;; The query is renamed apart like a clause used at step 0 (the search
;; numbers its steps from 1), so its ?_ become distinct variables; each
;; answer names the query's own variables, and gives the value of their
;; step-0 copies.
(define (respuesta consulta sustitucion)
  (let armar ((vs (variables-de consulta)))
    (cond ((null? vs) '())
          ((oculta? (car vs)) (armar (cdr vs)))
          (else (cons (cons (car vs)
                            (instanciado (simbolo-con-sufijo (car vs) 0)
                                         sustitucion))
                      (armar (cdr vs)))))))

(define (clausulas-de programa)
  (cond ((null? programa) '())
        ((eq? (car (car programa)) '?-) (clausulas-de (cdr programa)))
        (else (cons (car programa) (clausulas-de (cdr programa))))))

;; The answers as a stream: () or (respuesta . promesa-del-resto).
;; The success continuation builds a stream cell whose tail, when forced,
;; resumes the search through the failure continuation.
(define (flujo-de-respuestas consulta programa)
  (demostracion (renombrada consulta 0) (clausulas-de programa) '() 1
                (lambda (sustitucion n fracaso)
                  (cons (respuesta consulta sustitucion) (delay (fracaso))))
                (lambda () '())))

(define (primeras-del-flujo n flujo)
  (if (or (= n 0) (null? flujo))
      '()
      (cons (car flujo)
            (if (= n 1) '() (primeras-del-flujo (- n 1) (force (cdr flujo)))))))

(define (todas-del-flujo flujo)
  (if (null? flujo)
      '()
      (cons (car flujo) (todas-del-flujo (force (cdr flujo))))))

(define (respuestas consulta programa)
  (todas-del-flujo (flujo-de-respuestas consulta programa)))

(define (primeras-respuestas n consulta programa)
  (primeras-del-flujo n (flujo-de-respuestas consulta programa)))

;; For each (?- goal ...) of programa, in order, its first n answers; the
;; clauses are every clause of programa, before or after the query, as when
;; Prolog consults a whole file before answering.
(define (resultados n programa)
  (let recorrer ((elementos programa))
    (cond ((null? elementos) '())
          ((eq? (car (car elementos)) '?-)
           (cons (primeras-respuestas n (cdr (car elementos)) programa)
                 (recorrer (cdr elementos))))
          (else (recorrer (cdr elementos))))))
