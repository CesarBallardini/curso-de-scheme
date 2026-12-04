;;; prelude.scm -- stand-in for the course prelude (item n of the checklist).
;;; A reduced version of the Simply Scheme words/sentences library plus a
;;; `verificar` test helper.  Loaded once with loadPrelude(); every fresh
;;; environment imports the names listed in *exports*.

(define (word->string wd)
  (cond ((string? wd) wd)
        ((symbol? wd) (symbol->string wd))
        ((number? wd) (number->string wd))
        ((char? wd) (string wd))
        (else (error "no es una palabra:" wd))))

(define (string->word s)
  (let ((n (string->number s)))
    (if (and n (not (string=? s "")) (exact? n)) n (string->symbol s))))

(define (word? x) (or (symbol? x) (number? x) (string? x) (char? x)))

(define (sentence? x)
  (or (null? x) (and (pair? x) (word? (car x)) (sentence? (cdr x)))))

(define (empty? x)
  (or (null? x) (and (word? x) (string=? (word->string x) ""))))

(define (word . wds)
  (string->word (apply string-append (map word->string wds))))

(define (sentence . args)
  (let loop ((args args))
    (cond ((null? args) '())
          ((null? (car args)) (loop (cdr args)))
          ((pair? (car args)) (append (car args) (loop (cdr args))))
          ((word? (car args)) (cons (car args) (loop (cdr args))))
          (else (error "argumento inválido para sentence:" (car args))))))

(define se sentence)

(define (first x)
  (cond ((pair? x) (car x))
        ((null? x) (error "first: la oración está vacía"))
        (else (let ((s (word->string x)))
                (if (string=? s "")
                    (error "first: la palabra está vacía")
                    (string->word (substring s 0 1)))))))

(define (butfirst x)
  (cond ((pair? x) (cdr x))
        ((null? x) (error "butfirst: la oración está vacía"))
        (else (let ((s (word->string x)))
                (if (string=? s "")
                    (error "butfirst: la palabra está vacía")
                    (string->word (substring s 1 (string-length s))))))))

(define bf butfirst)

(define (last x)
  (cond ((pair? x) (if (null? (cdr x)) (car x) (last (cdr x))))
        ((null? x) (error "last: la oración está vacía"))
        (else (let* ((s (word->string x)) (n (string-length s)))
                (if (= n 0)
                    (error "last: la palabra está vacía")
                    (string->word (substring s (- n 1) n)))))))

(define (butlast x)
  (cond ((pair? x) (if (null? (cdr x)) '() (cons (car x) (butlast (cdr x)))))
        ((null? x) (error "butlast: la oración está vacía"))
        (else (let* ((s (word->string x)) (n (string-length s)))
                (if (= n 0)
                    (error "butlast: la palabra está vacía")
                    (string->word (substring s 0 (- n 1))))))))

(define bl butlast)

(define (count x)
  (if (empty? x) 0 (+ 1 (count (bf x)))))

(define (item n x)
  (if (= n 1) (first x) (item (- n 1) (bf x))))

(define (member? a x)
  (cond ((empty? x) #f)
        ((equal? a (first x)) #t)
        (else (member? a (bf x)))))

(define (every f x)
  (if (empty? x) '() (se (f (first x)) (every f (bf x)))))

(define (keep pred x)
  (cond ((empty? x) (if (pair? x) '() (if (null? x) '() "")))
        ((pred (first x)) (if (word? x)
                              (word (first x) (keep pred (bf x)))
                              (se (first x) (keep pred (bf x)))))
        (else (keep pred (bf x)))))

(define (accumulate f x)
  (if (empty? (bf x)) (first x) (f (first x) (accumulate f (bf x)))))

(define (appearances a x)
  (count (keep (lambda (y) (equal? y a)) x)))

;; (verificar expr esperado) -- one hidden check, reported as a line of text.
(define-syntax verificar
  (syntax-rules ()
    ((_ expr esperado)
     (let ((obtenido expr))
       (if (equal? obtenido esperado)
           (begin (display "✔ ") (write 'expr) (newline) #t)
           (begin (display "✘ ") (write 'expr)
                  (display " dio ") (write obtenido)
                  (display ", se esperaba ") (write esperado) (newline) #f))))))

(define *exports*
  '(word sentence se first butfirst bf last butlast bl word? sentence? empty?
    count item member? every keep accumulate appearances verificar))
