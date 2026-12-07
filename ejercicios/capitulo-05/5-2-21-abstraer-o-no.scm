; fuentes: CA-15.6, CA-15.7
;;; clasificar
; Cada fila describe dos funciones, o dos cuentas, que hoy se escriben
; igual o casi igual. abstraer: escribir una sola, con lo que cambia
; como parámetro, y obtener las dos de ella. no abstraer: dejar dos
; definiciones separadas, aunque se repitan.
; opciones: abstraer, no abstraer
"suma-de-enteros y suma-de-cuadrados, del ejemplo 5-2-sumatoria: las dos suman los valores de un término para cada entero entre dos cotas." ; ⇒ abstraer
; Son iguales por necesidad: las dos son una sumatoria, y si la manera de recorrer las cotas tuviera un error, lo tendrían las dos. La abstracción es sumatoria.
"El precio con IVA de un artículo, que hoy es el precio por 121/100, y el precio con el recargo por pagar en cuotas, que hoy también es del 21 %." ; ⇒ no abstraer
; Son iguales por casualidad: el IVA lo fija una ley, y el recargo, la tarjeta. Si se calculan con la misma función, el día que el recargo pase al 25 % el IVA cambia con él.
"insertado-a-la-derecha e insertado-a-la-izquierda, del ejemplo 5-2-insertar-generico: recorren la lista de la misma manera, y difieren solo en cómo arman el resultado cuando encuentran a viejo." ; ⇒ abstraer
; Buscar la primera aparición es una regla que comparten: si se decide comparar con eqv? en lugar de equal?, tiene que cambiar en las dos. La abstracción es insertado-segun.
"La nota mínima para aprobar un parcial y la cantidad de parciales del curso, que hoy valen 4 las dos, en un programa que calcula la condición de cada alumno." ; ⇒ no abstraer
; Que las dos valgan 4 no dice nada de una sobre la otra: un cuatrimestre con tres parciales no cambia la nota para aprobar. Van como dos definiciones con nombres distintos, aunque tengan el mismo valor.
"partida-nueva y partida-reiniciada de un juego: las dos devuelven el tablero del comienzo, y el reglamento dice que reiniciar es volver al comienzo." ; ⇒ abstraer
; El reglamento las hace iguales: si el tablero inicial cambia, el de reiniciar tiene que cambiar igual. Una se define con la otra, o las dos con un mismo tablero-inicial.
"pelicula-titulo y libro-titulo, los selectores del ejemplo 4-1-catalogo-etiquetado: hoy las dos son (cadr a), porque el título es el segundo campo de cada registro." ; ⇒ no abstraer
; La coincidencia sale de cómo se ordenaron los campos. Si el libro gana un campo antes del título, su selector cambia y el de la película no: cada registro tiene su barrera (sección 4.1).
"La validación del número de documento en el alta de un socio y en el cambio de sus datos: las dos tienen que aceptar exactamente los mismos números." ; ⇒ abstraer
; La regla es una sola. Con dos copias, una corrección en el alta que no llega al cambio de datos deja socios que se pueden anotar con un número que después no pueden corregir.
"El costo de un envío, 500 pesos por kilo, y la multa por devolver tarde un libro de la biblioteca, 500 pesos por día." ; ⇒ no abstraer
; Una multiplicación por 500 en los dos lados, pero de cosas que no tienen nada que ver: compartirla obligaría a pensar en la biblioteca cada vez que cambia la tarifa del correo.
"cantidad-nodos-nario y suma-de-nario, del ejemplo 5-2-map-en-arboles: las dos suman lo que aporta cada nodo (un 1, o su valor) a los resultados de sus hijos, con apply + sobre el map de los hijos." ; ⇒ abstraer
; Recorren el árbol de la misma manera, y solo cambia lo que aporta cada nodo (un 1 o su valor). La sección 5.6 escribe esa abstracción, plegar-arbol.
