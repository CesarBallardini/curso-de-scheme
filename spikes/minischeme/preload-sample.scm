;;; preload-sample.scm -- stand-in (~100 lines) for the Simply Scheme
;;; words/sentences library plus a `verificar` helper, used to test preloading.

(define (word->string wd)
  (cond ((string? wd) wd)
        ((symbol? wd) (symbol->string wd))
        ((number? wd) (number->string wd))
        ((char? wd) (string wd))
        (else "")))

(define (string->word s)
  (let ((n (string->number s)))
    (if n n (string->symbol s))))

(define (word? x)
  (or (symbol? x) (number? x) (string? x) (char? x)))

(define (sentence? x)
  (or (null? x)
      (and (pair? x) (word? (car x)) (sentence? (cdr x)))))

(define (empty? x)
  (or (null? x)
      (and (word? x) (= (string-length (word->string x)) 0))))

(define (word . args)
  (string->word (apply string-append (map word->string args))))

(define (sentence . args)
  (define (as-list x)
    (cond ((null? x) '())
          ((pair? x) x)
          (else (list x))))
  (let loop ((xs args))
    (if (null? xs)
        '()
        (append (as-list (car xs)) (loop (cdr xs))))))

(define se sentence)

(define (first x)
  (if (pair? x)
      (car x)
      (string->word (substring (word->string x) 0 1))))

(define (last x)
  (if (pair? x)
      (if (null? (cdr x)) (car x) (last (cdr x)))
      (let ((s (word->string x)))
        (string->word (substring s (- (string-length s) 1) (string-length s))))))

(define (butfirst x)
  (if (pair? x)
      (cdr x)
      (let ((s (word->string x)))
        (string->word (substring s 1 (string-length s))))))

(define (butlast x)
  (if (pair? x)
      (reverse (cdr (reverse x)))
      (let ((s (word->string x)))
        (string->word (substring s 0 (- (string-length s) 1))))))

(define bf butfirst)
(define bl butlast)

(define (count x)
  (if (pair? x) (length x) (if (null? x) 0 (string-length (word->string x)))))

(define (item n x)
  (if (= n 1) (first x) (item (- n 1) (butfirst x))))

(define (member? a x)
  (cond ((empty? x) #f)
        ((equal? a (first x)) #t)
        (else (member? a (butfirst x)))))

(define (every f sent)
  (if (empty? sent)
      '()
      (sentence (f (first sent)) (every f (butfirst sent)))))

(define (keep pred sent)
  (cond ((empty? sent) '())
        ((pred (first sent)) (sentence (first sent) (keep pred (butfirst sent))))
        (else (keep pred (butfirst sent)))))

(define (accumulate f sent)
  (if (empty? (butfirst sent))
      (first sent)
      (f (first sent) (accumulate f (butfirst sent)))))

(define (reduce f sent) (accumulate f sent))

(define (repeated f n)
  (if (= n 0)
      (lambda (x) x)
      (lambda (x) (f ((repeated f (- n 1)) x)))))

;;; verificar: compara un resultado con lo esperado y devuelve un mensaje.
(define *verificaciones* 0)
(define *fallas* 0)

(define (verificar obtenido esperado)
  (set! *verificaciones* (+ *verificaciones* 1))
  (if (equal? obtenido esperado)
      'ok
      (begin
        (set! *fallas* (+ *fallas* 1))
        (list 'falla 'obtenido obtenido 'esperado esperado))))

(define (resumen-verificaciones)
  (list *verificaciones* 'verificaciones *fallas* 'fallas))
