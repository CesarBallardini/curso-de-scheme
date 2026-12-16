# Mechanism A of the Prolog spike: the course's Hoot image (hoot/Dockerfile,
# Guile Hoot 0.9.0 with the course's fixes) plus read-hash-extend in Hoot's
# reader, lib/hoot/read.scm.  `hoot compile` builds Hoot's library from these
# installed sources on every compilation, so patching them is enough to
# try the change; in the course it would be one more commit on the author's
# copy of Hoot (hoot/github-copy.md).
#
# The change, Guile's API: (read-hash-extend char proc) makes the reader
# call (proc char port) when it meets #char that it does not know itself;
# proc reads what follows from port and returns the datum.  Unlike Guile,
# an extension cannot override a built-in # syntax (#t, #(, #\ ...).
ARG HOOT_IMAGE=curso-de-scheme/hoot:course-0.9.0-1
FROM ${HOOT_IMAGE}
RUN f=/usr/share/guile-hoot/0.9.0/lib/hoot/read.scm \
 && perl -0pi -e 's/\(export read read-syntax string->number\)/(export read read-syntax string->number read-hash-extend)/' "$f" \
 && perl -0pi -e 's/(  \(define \(%read port annotate strip-annotation\)\n)/  ;; Extensions of the # syntax: an association list (char . proc).\n  (define hash-extensions (quote ()))\n  (define (read-hash-extend ch proc)\n    (set! hash-extensions (cons (cons ch proc) hash-extensions)))\n  (define (hash-extension ch)\n    (let lp ((l hash-extensions))\n      (cond ((null? l) #f)\n            ((eqv? (car (car l)) ch) (cdr (car l)))\n            (else (lp (cdr l))))))\n\n$1/' "$f" \
 && perl -0pi -e 's/\(else\n             \(error "Unknown # object: ~S" \(string #\\# ch\)\)\)/(else\n             (let ((extension (hash-extension ch)))\n               (if extension\n                   (extension ch port)\n                   (error "Unknown # object: ~S" (string #\\# ch)))))/' "$f" \
 && grep -q "read-syntax string->number read-hash-extend)" "$f" \
 && grep -q "(define (read-hash-extend ch proc)" "$f" \
 && grep -q "(extension ch port)" "$f"
WORKDIR /work
