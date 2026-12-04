; fuentes: HtDP2e-ej-232, HtDP2e-ej-233
;;; contexto
(define titulo "notas")
(define otros '(("beto" 27) ("carla" 45)))
;;; escribir
; Parte A. Reescribir cada cuasicita sin cuasicita, usando solo list,
; cons, append y los datos citados que ya estaban. La expresión tiene que
; valer lo mismo que la cuasicita.
; ? `(1 "uno" ,(+ 1 1) #f)
(list 1 "uno" (+ 1 1) #f)
; Cada elemento con coma se escribe sin la coma: list ya evalúa sus
; argumentos.
; ? `(("ana" ,(* 2 15)) ("beto" 27))
(list (list "ana" (* 2 15)) (list "beto" 27))
; ? `(html (head (title ,titulo)) (body (h1 ,titulo) (p "Una página")))
(list 'html
      (list 'head (list 'title titulo))
      (list 'body (list 'h1 titulo) (list 'p "Una página")))
; ? `(0 ,@'(1 2 3) 4)
(cons 0 (append '(1 2 3) (list 4)))
; También vale (append (list 0) '(1 2 3) (list 4)).
; ? `(("ana" 30) ,@otros)
(cons (list "ana" 30) otros)
; También vale (append (list (list "ana" 30)) otros).
;;; predecir
; Parte B. El valor de cada cuasicita.
`(1 "uno" ,(+ 1 1) #f)                ; ⇒ (1 "uno" 2 #f)
`(("ana" ,(* 2 15)) ("beto" 27))      ; ⇒ (("ana" 30) ("beto" 27))
`(html (head (title ,titulo)) (body (h1 ,titulo) (p "Una página")))
; ⇒ (html (head (title "notas")) (body (h1 "notas") (p "Una página")))
`(0 ,@'(1 2 3) 4)                     ; ⇒ (0 1 2 3 4)
`(("ana" 30) ,@otros)                 ; ⇒ (("ana" 30) ("beto" 27) ("carla" 45))
