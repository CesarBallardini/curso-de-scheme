; fuentes: 6090-HW2-2
;;; propuesto
; 1. o-exclusivo recibe dos booleanos y devuelve #t si exactamente uno de
;    los dos es #t, y #f si no.
(define (o-exclusivo a b)
  ...)

; 2. censurada recibe una palabra (una cadena). Si es una de las tres
;    palabras prohibidas, devuelve una cadena de asteriscos del mismo
;    largo; si no, la palabra misma.
(define prohibidas '("caramba" "rayos" "recorcholis"))

(define (censurada palabra)
  ...)
;;; solucion
(define (o-exclusivo a b)
  (if a (not b) b))

(define prohibidas '("caramba" "rayos" "recorcholis"))

(define (censurada palabra)
  (if (member palabra prohibidas)
      (make-string (string-length palabra) #\*)
      palabra))
;;; alternativa con-and-y-or
(define (o-exclusivo a b)
  (and (or a b)
       (not (and a b))))

(define prohibidas '("caramba" "rayos" "recorcholis"))

(define (censurada palabra)
  (if (or (string=? palabra (car prohibidas))
          (string=? palabra (cadr prohibidas))
          (string=? palabra (caddr prohibidas)))
      (make-string (string-length palabra) #\*)
      palabra))
;;; pruebas
(probar "#t y #t" (o-exclusivo #t #t) #f)
(probar "#t y #f" (o-exclusivo #t #f) #t)
(probar "#f y #t" (o-exclusivo #f #t) #t)
(probar "#f y #f" (o-exclusivo #f #f) #f)
(probar "rayos" (censurada "rayos") "*****")
(probar "recorcholis" (censurada "recorcholis") "***********")
(probar "caramba" (censurada "caramba") "*******")
(probar "una palabra permitida" (censurada "mate") "mate")
(probar "otra palabra permitida" (censurada "rayo") "rayo")
