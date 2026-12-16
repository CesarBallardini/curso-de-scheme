;;; compile-with-extension.scm -- compiles a Hoot program whose source uses
;;; #prolog{ ... }, by registering the parser with the host Guile's own
;;; read-hash-extend before calling Hoot's compile-file, which reads the
;;; program with that reader.
;;;
;;;   guile compile-with-extension.scm PARSER INPUT OUTPUT [--no-extension]
;;;
;;; With --no-extension the parser is not registered (the control case).
(use-modules ((hoot compile) #:select ((compile-file . hoot-compile-file)))
             (ice-9 match))
(match (cdr (command-line))
  ((parser input output . flags)
   (unless (member "--no-extension" flags)
     (load (canonicalize-path parser))
     (read-hash-extend #\p lectura-de-prolog))
   (hoot-compile-file input #:output-file output)))
