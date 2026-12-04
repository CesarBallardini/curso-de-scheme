;;;
;;; ms-read : input-port -> datum | eof
;;;   Minimal S-expression reader for MiniScheme (legacy top-level WebRacket mode).
;;;   WebRacket's legacy runtime stubs out `read` ("the Racket reader is not supported
;;;   by WebRacket yet"); the staged expander/read provider needs a Racket source
;;;   checkout. build.sh therefore rewrites MiniScheme's `(read in)` to `(ms-read in)`.
;;;
;;;   Supports: lists ( ) [ ], dotted pairs, ' ` , ,@, strings with \n \t \\ \" escapes,
;;;   #t #f #true #false, #\c #\space #\newline #\tab #\nul #\xHH, vectors #( ),
;;;   numbers via string->number (integers, decimals, 1/3, 1e3, #x..), symbols,
;;;   comments ; #| |# and #; datum.
;;;

(define (ms-read-error fmt . args)
  (error 'read (apply format fmt args)))

(define (ms-delimiter? c)
  (or (eof-object? c)
      (char-whitespace? c)
      (memv c '(#\( #\) #\[ #\] #\" #\; #\'  #\` #\,))))

(define (ms-skip-block-comment in depth)
  (define c (read-char in))
  (cond
    [(eof-object? c) (ms-read-error "unterminated #| comment")]
    [(and (char=? c #\|) (eqv? (peek-char in) #\#))
     (read-char in)
     (unless (= depth 1) (ms-skip-block-comment in (- depth 1)))]
    [(and (char=? c #\#) (eqv? (peek-char in) #\|))
     (read-char in)
     (ms-skip-block-comment in (+ depth 1))]
    [else (ms-skip-block-comment in depth)]))

;; skip whitespace and comments; returns the next significant char (peeked) or eof
(define (ms-skip in)
  (define c (peek-char in))
  (cond
    [(eof-object? c) c]
    [(char-whitespace? c) (read-char in) (ms-skip in)]
    [(char=? c #\;)
     (let loop () (define d (read-char in))
       (unless (or (eof-object? d) (char=? d #\newline)) (loop)))
     (ms-skip in)]
    [(and (char=? c #\#) (eqv? (peek-char in 1) #\|))
     (read-char in) (read-char in) (ms-skip-block-comment in 1) (ms-skip in)]
    [(and (char=? c #\#) (eqv? (peek-char in 1) #\;))
     (read-char in) (read-char in)
     (when (eof-object? (ms-read in)) (ms-read-error "expected a datum after #;"))
     (ms-skip in)]
    [else c]))

(define (ms-read-token in)
  (let loop ([acc '()])
    (define c (peek-char in))
    (if (ms-delimiter? c)
        (list->string (reverse acc))
        (loop (cons (read-char in) acc)))))

(define (ms-token->datum tok)
  (or (string->number tok)
      (if (string=? tok ".")
          (ms-read-error "illegal use of `.`")
          (string->symbol tok))))

(define (ms-read-string in)
  (let loop ([acc '()])
    (define c (read-char in))
    (cond
      [(eof-object? c) (ms-read-error "expected a closing `\"`")]
      [(char=? c #\") (list->string (reverse acc))]
      [(char=? c #\\)
       (define e (read-char in))
       (loop (cons (case e
                     [(#\n) #\newline] [(#\t) #\tab] [(#\r) #\return]
                     [(#\0) (integer->char 0)] [(#\\) #\\] [(#\") #\"]
                     [else (if (eof-object? e) (ms-read-error "expected a closing `\"`") e)])
                   acc))]
      [else (loop (cons c acc))])))

(define ms-char-names
  '(("space" . #\space) ("newline" . #\newline) ("tab" . #\tab) ("nul" . #\nul)
    ("null" . #\nul) ("return" . #\return) ("linefeed" . #\newline)
    ("backspace" . #\backspace) ("delete" . #\rubout) ("rubout" . #\rubout)
    ("altmode" . #\u1B) ("escape" . #\u1B) ("page" . #\page) ("alarm" . #\u7)))

(define (ms-read-char-literal in)
  (define first (read-char in))
  (when (eof-object? first) (ms-read-error "expected a character after #\\"))
  (if (ms-delimiter? (peek-char in))
      first
      (let* ([rest (ms-read-token in)]
             [name (string-append (string first) rest)]
             [named (assoc name ms-char-names)])
        (cond
          [named (cdr named)]
          [(and (memv first '(#\x #\u)) (string->number rest 16))
           => integer->char]
          [else (ms-read-error "bad character constant #\\~a" name)]))))

(define (ms-read-list in close)
  (let loop ([acc '()])
    (define c (ms-skip in))
    (cond
      [(eof-object? c) (ms-read-error "expected a `~a` to close `~a`" close (if (char=? close #\)) "(" "["))]
      [(memv c '(#\) #\]))
       (read-char in)
       (unless (char=? c close)
         (ms-read-error "unexpected `~a` (expected `~a`)" c close))
       (reverse acc)]
      [(and (char=? c #\.) (ms-delimiter? (peek-char in 1)) (pair? acc))
       (read-char in)
       (define tail (ms-read in))
       (define c2 (ms-skip in))
       (unless (and (char? c2) (char=? c2 close))
         (ms-read-error "illegal use of `.`"))
       (read-char in)
       (let build ([xs acc] [result tail])
         (if (null? xs) result (build (cdr xs) (cons (car xs) result))))]
      [else (loop (cons (ms-read in) acc))])))

(define (ms-read-quoted in sym)
  (define d (ms-read in))
  (when (eof-object? d) (ms-read-error "expected a datum after ~a" sym))
  (list sym d))

(define (ms-read in)
  (define c (ms-skip in))
  (cond
    [(eof-object? c) c]
    [(memv c '(#\( #\[)) (read-char in) (ms-read-list in (if (char=? c #\() #\) #\]))]
    [(memv c '(#\) #\])) (read-char in) (ms-read-error "unexpected `~a`" c)]
    [(char=? c #\') (read-char in) (ms-read-quoted in 'quote)]
    [(char=? c #\`) (read-char in) (ms-read-quoted in 'quasiquote)]
    [(char=? c #\,)
     (read-char in)
     (if (eqv? (peek-char in) #\@)
         (begin (read-char in) (ms-read-quoted in 'unquote-splicing))
         (ms-read-quoted in 'unquote))]
    [(char=? c #\") (read-char in) (ms-read-string in)]
    [(char=? c #\#)
     (define n (peek-char in 1))
     (cond
       [(eqv? n #\() (read-char in) (read-char in) (list->vector (ms-read-list in #\)))]
       [(eqv? n #\\) (read-char in) (read-char in) (ms-read-char-literal in)]
       [else
        (define tok (ms-read-token in))
        (cond
          [(member tok '("#t" "#true")) #t]
          [(member tok '("#f" "#false")) #f]
          [(string->number tok) => values]
          [else (ms-read-error "bad syntax `~a`" tok)])])]
    [else (ms-token->datum (ms-read-token in))]))
