;;; glue-read-hash-extend.scm -- mechanism A: #prolog{ ... } through a
;;; read-hash-extend added to Hoot's reader (Dockerfile in this directory).
;;;
;;; build-hoot.sh makes build/runner-read-hash-extend.scm from
;;; hoot/runner.scm: it adds (hoot read) to the runner's use-modules, then
;;; appends ../prolog-sintaxis.scm, this file and the runner's last line.
;;; The runner itself is unchanged: its `read` now dispatches #p to the
;;; parser.  For the experiment, read-hash-extend is also offered to the
;;; student's environment, so a block can add its own # syntax at run time.

(read-hash-extend #\p lectura-de-prolog)

(module-define! compat 'read-hash-extend read-hash-extend)
(module-export! compat 'read-hash-extend)
