;;; compilado.scm -- #prolog{ ... } in a program compiled ahead of time.
;;;
;;; build-hoot.sh (variant `compiled`) puts a use-modules line and
;;; ../prolog.scm before this file and compiles the result with
;;; compile-with-extension.scm.  `hoot compile` reads the whole program
;;; with the host Guile's reader before it expands anything, so the
;;; extension must be registered in the compiling process, not in the
;;; program.  The program returns the answers written to a string.
(define familia
  #prolog{
    padre(juan, carlos).
    padre(carlos, ana).
    abuelo(X, Z) :- padre(X, Y), padre(Y, Z).
  })

(let ((p (open-output-string)))
  (write (respuestas '((abuelo juan ?q)) familia) p)
  (get-output-string p))
