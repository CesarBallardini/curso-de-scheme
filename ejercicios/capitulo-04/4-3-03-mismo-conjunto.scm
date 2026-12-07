; fuentes: 61A-L6.3
; Escribir el árbol de búsqueda que resulta de insertar, uno por uno y
; en el orden dado, los mismos seis números en un árbol vacío, como hace
; insertado del ejemplo 4-3-insertar. Después, comparar los árboles.
;;; escribir
; Cada árbol, escrito como la lista (valor izq der), citada, con () como
; árbol vacío.
; ? El árbol de insertar 8, 3, 13, 5, 10, 15.
'(8 (3 () (5 () ())) (13 (10 () ()) (15 () ())))
; El 8 queda en la raíz. El 3 va a su izquierda y el 13, a su derecha. El 5 es menor que 8 y mayor que 3: derecho del 3. El 10 es mayor que 8 y menor que 13: izquierdo del 13. El 15 baja a la derecha del 8 y del 13.
; ? El árbol de insertar 5, 3, 13, 8, 15, 10.
'(5 (3 () ()) (13 (8 () (10 () ())) (15 () ())))
; Ahora la raíz es el 5, y a su izquierda solo queda el 3. El 10 baja a la derecha del 5, a la izquierda del 13 y a la derecha del 8.
; ? El árbol de insertar 13, 5, 15, 3, 10, 8.
'(13 (5 (3 () ()) (10 (8 () ()) ())) (15 () ()))
; Con el 13 en la raíz, solo el 15 es mayor: el resto cuelga a la izquierda. El 8 baja a la izquierda del 13, a la derecha del 5 y a la izquierda del 10.
; ? El árbol de insertar 3, 5, 8, 10, 13, 15, en orden creciente.
'(3 () (5 () (8 () (10 () (13 () (15 () ()))))))
; Cada número es mayor que todos los anteriores y va siempre a la derecha: el árbol es una cadena, una lista disfrazada.
;;; clasificar
; Con los cuatro árboles de arriba, en el orden en que se pidieron.
; opciones: primero, segundo, tercero, cuarto, todos, ninguno
"El más bajo de los cuatro árboles" ; ⇒ primero
; El primero tiene altura 2: debajo de la raíz hay dos niveles. El segundo y el tercero tienen altura 3, y la cadena, 5.
"El que convierte la búsqueda en un recorrido de lista" ; ⇒ cuarto
; En la cadena, buscar el 15 compara con los seis nodos, uno por uno, como en una lista ordenada.
"Los que tienen como inorden (3 5 8 10 13 15)" ; ⇒ todos
; Los cuatro son árboles de búsqueda con los mismos números, y el inorden de un árbol de búsqueda lista sus valores de menor a mayor, sea cual sea su forma.
"El que tiene el 8 como hoja" ; ⇒ tercero
; En el primero el 8 es la raíz; en el segundo tiene al 10 de hijo derecho, y en la cadena, al 10 también. Solo en el tercero cuelga sin hijos, a la izquierda del 10.
