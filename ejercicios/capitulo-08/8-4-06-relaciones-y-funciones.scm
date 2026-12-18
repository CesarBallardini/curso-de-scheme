; fuentes: DP-Q7.1-3, DP-Q7.1-4
;;; clasificar
; Elegir si cada afirmación es verdadera o falsa. Las tablas son las de
; la sección 8.4: libros, socios y préstamos, con sus esquemas.
; opciones: verdadera, falsa
"Una función definida por extensión, escrita como una tabla de pares de la sección 3.9, es una relación de dos columnas: la clave y el valor." ; ⇒ verdadera
; Cada par (clave . valor) es una fila: tabla-de-funcion del ejemplo hace justo ese paso.
"Toda relación es una función de su primera columna." ; ⇒ falsa
; En la tabla de préstamos, el libro 101 aparece en dos filas: el código no determina el resto de la fila, y valor-de solo encuentra la primera.
"La tabla de libros es una función del código: a cada código le corresponde una sola fila." ; ⇒ verdadera
; Ningún código se repite, así que valor-de sobre las filas de libros encuentra la única fila de cada código.
"En una base funcional, preguntar por el título de un libro es aplicar una función al código del libro." ; ⇒ verdadera
; Es la idea de Drawing Programs: cada relación es una función por extensión, y una consulta por la clave es una aplicación, como (valor-de 103 filas 'no-esta).
"En una base funcional, los libros de un autor también se obtienen aplicando una sola vez la función de los libros a ese autor." ; ⇒ falsa
; El autor no es la clave de esa función: hay que recorrer todas las filas (una selección), o escribir otra función cuya clave sea el autor, que es lo que hace un índice (sección 8.8).
"Escribir el modelo de un dominio como funciones por extensión obliga a decidir qué datos son la clave de cada función y cuáles son su valor." ; ⇒ verdadera
; El parámetro de la función es la clave de la relación, y el valor que devuelve son las otras columnas. Es la tabla de equivalencias del texto.
"Una base relacional pregunta con operaciones sobre conjuntos de filas, como seleccionar, proyectar y reunir; una funcional, aplicando funciones a sus argumentos." ; ⇒ verdadera
; Es la diferencia de fondo entre las dos vistas, aunque guarden la misma información.
"Una función por extensión puede tener un caso general para las claves que no están, y una tabla relacional tiene la misma regla." ; ⇒ falsa
; valor-de devuelve el valor por omisión cuando la clave no está; en una tabla, una fila que no está simplemente no está, y una selección que no la encuentra da una tabla sin filas.
"Juntar dos funciones por extensión con el mismo dominio en una que devuelva los dos valores es reunir sus dos tablas por la columna clave." ; ⇒ verdadera
; Con precio-de y otra función del producto a la cantidad, la reunión por producto da filas (producto precio cantidad): la función del producto a los dos valores.
"La unión de dos tablas del mismo esquema puede tener más filas que las dos tablas juntas." ; ⇒ falsa
; Cada fila de la unión viene de alguna de las dos, y las repetidas se cuentan una sola vez: a lo sumo tiene tantas filas como las dos juntas.
