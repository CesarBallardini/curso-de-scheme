;;; Biblioteca mínima al estilo Simply Scheme (palabras y oraciones)
;;; más un ayudante `verificar` para los chequeos ocultos.
;;; R5RS portable: debe cargar igual en Chez Scheme y en Calysto Scheme.

(define (word->string wd)
  (cond ((string? wd) wd)
        ((number? wd) (number->string wd))
        ((symbol? wd) (symbol->string wd))
        ((char? wd) (list->string (list wd)))
        (else (error "word->string: no es una palabra:" wd))))

(define (string->word s)
  (let ((n (string->number s)))
    (if n n (string->symbol s))))

(define (word . wds)
  (string->word (apply string-append (map word->string wds))))

(define (word? x)
  (or (symbol? x) (number? x) (string? x)))

(define (sentence? x)
  (and (list? x)
       (let loop ((xs x))
         (or (null? xs)
             (and (word? (car xs)) (loop (cdr xs)))))))

(define (sentence . parts)
  (let loop ((ps parts) (acc '()))
    (cond ((null? ps) (reverse acc))
          ((null? (car ps)) (loop (cdr ps) acc))
          ((list? (car ps)) (loop (cdr ps) (append (reverse (car ps)) acc)))
          (else (loop (cdr ps) (cons (car ps) acc))))))

(define se sentence)

(define (empty? x)
  (or (null? x) (and (word? x) (= (string-length (word->string x)) 0))))

(define (first x)
  (if (pair? x)
      (car x)
      (string->word (substring (word->string x) 0 1))))

(define (butfirst x)
  (if (pair? x)
      (cdr x)
      (let ((s (word->string x)))
        (string->word (substring s 1 (string-length s))))))

(define bf butfirst)

(define (last x)
  (if (pair? x)
      (if (null? (cdr x)) (car x) (last (cdr x)))
      (let ((s (word->string x)))
        (string->word (substring s (- (string-length s) 1) (string-length s))))))

(define (butlast x)
  (if (pair? x)
      (reverse (cdr (reverse x)))
      (let ((s (word->string x)))
        (string->word (substring s 0 (- (string-length s) 1))))))

(define bl butlast)

(define (count x)
  (if (list? x) (length x) (string-length (word->string x))))

(define (item n x)
  (if (= n 1) (first x) (item (- n 1) (butfirst x))))

(define (member? a x)
  (cond ((empty? x) #f)
        ((equal? a (first x)) #t)
        (else (member? a (butfirst x)))))

(define (every f x)
  (if (empty? x)
      '()
      (sentence (f (first x)) (every f (butfirst x)))))

(define (keep pred x)
  (cond ((empty? x) (if (list? x) '() ""))
        ((pred (first x))
         (if (list? x)
             (cons (first x) (keep pred (butfirst x)))
             (word (first x) (keep pred (butfirst x)))))
        (else (keep pred (butfirst x)))))

(define (accumulate f x)
  (if (empty? (butfirst x))
      (first x)
      (f (first x) (accumulate f (butfirst x)))))

(define (appearances a x)
  (count (keep (lambda (y) (equal? y a)) x)))

;;; --- Chequeos ocultos ---------------------------------------------------
;;; (verificar 'nombre esperado (lambda () expresion))
;;; Devuelve una oración legible; nunca aborta aunque la expresión falle.

(define *verificar-ok* 0)
(define *verificar-total* 0)

(define (verificar nombre esperado thunk)
  (set! *verificar-total* (+ *verificar-total* 1))
  (let ((obtenido (thunk)))
    (if (equal? obtenido esperado)
        (begin (set! *verificar-ok* (+ *verificar-ok* 1))
               (list 'ok nombre))
        (list 'falla nombre 'esperado esperado 'obtenido obtenido))))

(define (resumen-verificar)
  (list *verificar-ok* 'de *verificar-total* 'chequeos 'correctos))
