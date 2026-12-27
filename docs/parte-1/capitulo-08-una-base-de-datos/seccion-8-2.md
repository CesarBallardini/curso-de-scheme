---
prev:
  text: "8.1 Los registros y la base"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-1
next:
  text: "8.3 Consultas que devuelven consultas"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-3
---

# 8.2 Consultas con orden superior

Las consultas de la sección 8.1 se parecen mucho entre sí. `prestamos-abiertos` y `libros-de-autor`
tienen el mismo caso base, la misma rama que agrega el primero y la misma que lo saltea; solo cambia
la pregunta que se le hace a cada registro. El capítulo 5 separó esos esqueletos, y los escribió una
sola vez: el molde «filtrar» es `filtrar`, el molde «transformar» es `map`, y el molde «acumular» es
un plegado. Esta segunda etapa del proyecto escribe otra vez las consultas de la biblioteca con esas
funciones, y compara las dos versiones.

La idea de la etapa cabe en tres verbos, los de cualquier base de datos: **elegir filas**, **elegir
columnas** y **resumir**. Elegir filas es `filtrar` con un criterio; elegir columnas es `map` con un
selector; resumir es un plegado, que junta muchos valores en uno. Una consulta es, casi siempre, las
tres cosas una después de la otra.

::: actividad Antes de empezar
Estas son dos consultas del ejercicio 8-1-01, en su solución de referencia:

```scheme sin-ejecutar
(define (prestamos-abiertos prestamos)
  (cond ((null? prestamos) '())
        ((prestamo-abierto? (car prestamos))
         (cons (car prestamos) (prestamos-abiertos (cdr prestamos))))
        (else (prestamos-abiertos (cdr prestamos)))))

(define (libros-de-autor autor libros)
  (cond ((null? libros) '())
        ((eq? (libro-autor (car libros)) autor)
         (cons (car libros) (libros-de-autor autor (cdr libros))))
        (else (libros-de-autor autor (cdr libros)))))
```

1. Marcar lo que cambia de una a otra. ¿Cuántas de las cinco líneas son iguales, salvo los nombres?
2. Si una sola función hiciera el trabajo de las dos, ¿qué habría que pasarle como argumento?
3. ¿Qué función de la sección 5.4 recibe justamente eso?
4. Escribir, con esa función, una consulta nueva: los libros publicados antes de 1980.

La pregunta 3 la responde el ejemplo de esta sección, y la 4 se puede probar en su bloque.
:::

## Filas, columnas y resúmenes

Una lista de registros es una **tabla**: cada registro es una fila, y cada campo, una columna. La
lista de libros de la base del barrio, por ejemplo, es una tabla de ocho filas y cinco columnas:
código, título, autor, año y género. Las preguntas que se le hacen a una tabla se arman con tres
operaciones:

| Operación | Qué hace | Con qué se escribe | Ejemplo |
|---|---|---|---|
| Elegir filas | se queda con los registros que cumplen un criterio | `filtrar` y un predicado | los libros de un autor |
| Elegir columnas | cambia cada registro por uno de sus campos, o por algo calculado con ellos | `map` y un selector | los títulos de esos libros |
| Resumir | junta todos los valores en uno | un plegado, o `length` | cuántos son, el total, el mayor |

El ejemplo 5-6-registros de la sección 5.6 armó así una consulta sobre los legajos de una empresa: el
mayor sueldo de un área es elegir los legajos del área, quedarse con el sueldo de cada uno y plegar
con `max`. La biblioteca hace lo mismo con tres tablas.

## Las consultas de la 8.1, otra vez

El ejemplo trae las barreras, la base del barrio y las funciones del capítulo 5 que hacen falta, y
escribe con ellas las consultas de la sección 8.1 y algunas más.

::: ejemplo 8-2-consultas elegir filas, elegir columnas y resumir
<small>Fuentes: CA-7.22, CA-7.23. Basado en las búsquedas de la base de películas del capítulo 7 de
*Concrete Abstractions*, con otro dominio y datos propios; véase 5-6-registros.</small>
:::

- **Lo que se trae.** `filtrar` y `alguno?` son los de la sección 5.4, y `plegar-derecha` y
  `plegar-izquierda`, los de la 5.6. R5RS no los tiene, así que el bloque los define antes de
  usarlos; `map`, en cambio, es de R5RS. `libros` y `prestamos` son dos listas de la base con nombre
  corto, para que las formas de prueba quepan en una línea.
- **Elegir filas.** `libros-del-anio` le pasa a `filtrar` una `lambda` que recibe un libro y
  pregunta por su año. Esa `lambda` usa `anio`, que no es su parámetro sino el de
  `libros-del-anio`: la ve porque se escribió adentro, como la pregunta por el área de
  `mayor-sueldo-de`, en el ejemplo 5-6-registros.
  Así, `(libros-del-anio 1984 libros)` es `(filtrar (lambda (l) (= (libro-anio l) 1984)) libros)`;
  `filtrar` le hace la pregunta a cada uno de los ocho libros, y solo el 107 la cumple. Con 1990,
  ninguno, y el resultado es la lista vacía.
- **La misma consulta, más corta.** `libros-de-autor` tiene el mismo nombre, recibe lo mismo y
  devuelve lo mismo que en la sección 8.1: en el bloque, `(libros-de-autor 'molina libros)` da los
  dos libros de molina. Lo que cambió es cuánto hay que leer: de cinco líneas quedó una, y esa línea
  es la pregunta. `libros-del-genero` es igual, con otro campo.
- **Un criterio con `memq`.** `libros-de-autores` elige los libros de cualquiera de varios autores.
  `memq`, de la sección 1.6, devuelve la parte de la lista que empieza con el autor buscado, o `#f`.
  `filtrar` no necesita un `#t`: cualquier valor que no sea `#f` cuenta como verdadero, así que el
  resultado de `memq` sirve de respuesta tal como viene. Para no escribir los libros enteros, la
  forma de prueba se queda con sus códigos: `(104 106)`.
- **Elegir columnas.** `(map libro-titulo (libros-de-autor 'ferreyra libros))` aplica el selector a
  cada libro de ferreyra. Se lee de adentro hacia afuera: primero se eligen las filas, después la
  columna.
- **La pregunta como argumento.** `titulos-que-cumplen` recibe el criterio ya armado y lo pasa a
  `filtrar`: es una consulta que no sabe qué pregunta va a hacer. Con
  `(lambda (l) (< (libro-anio l) 1985))`, `filtrar` deja los libros 102, 105 y 107, y `map` cambia
  cada uno por su título. Con un criterio que nadie cumple, el teatro, `filtrar` da `()` y `map` de
  la lista vacía también.
- **Cuando la pregunta ya tiene nombre.** `prestamos-abiertos` es `(filtrar prestamo-abierto?
  prestamos)`, sin `lambda`: la auxiliar del ejercicio 8-1-01 ya es un predicado de un préstamo.
  `prestamos-de-socio` necesita la `lambda`, porque la pregunta depende del número que recibe.
- **Buscar con `filtrar`.** `libro-de-codigo` elige los libros con ese código, y si la lista que
  queda no está vacía, devuelve el primero; si está vacía, `#f`. Da lo mismo que la versión
  recursiva, pero trabaja más: `filtrar` recorre los ocho libros aunque el buscado sea el primero,
  mientras que la recursión de la sección 8.1 se detiene al encontrarlo.
- **«¿Hay alguno?» es `alguno?`.** `prestado?` pregunta si alguno de los préstamos es de ese libro y
  está abierto. `alguno?` se detiene en el primero que cumple, como la búsqueda recursiva, y
  devuelve `#t` o `#f`. El 102 está prestado, porque su segundo préstamo sigue abierto; el 101, no.
- **Cruzar dos listas.** `titulos-prestados-a` elige los préstamos del socio, y `map` cambia cada
  uno por el título de su libro, que busca con `libro-de-codigo` en la otra lista. La `lambda` que
  recibe `map` es una columna calculada: no es un campo del préstamo, sino algo que se obtiene a
  partir de él.
- **Resumir.** `dias-afuera` es otra columna calculada: los días entre la salida y la devolución de
  un préstamo. Sobre los siete préstamos cerrados de la base del barrio, `map` da sus días, y
  `plegar-derecha` con `+` y `0` los suma: 91. Contar es otro resumen, con `length` o con un plegado
  que suma 1 por cada fila sin mirarla. El año del libro más nuevo usa `max`, que no tiene neutro: el
  plegado parte del primer año, como `maximo` en el ejemplo 5-6-registros, y por eso esa forma no
  sirve para una lista vacía.

Para probar una variante: escribir los libros publicados entre dos años con un solo `filtrar` y un
`and` en el criterio; los nombres de los socios de un barrio; y el total de días de los préstamos
abiertos hasta el día 70, cambiando el criterio y la columna calculada del último resumen.

## Recursión y orden superior, comparados

La sección 8.1 escribió `prestamos-de-socio` con el molde «filtrar»:

```scheme sin-ejecutar
(define (prestamos-de-socio numero prestamos)
  (cond ((null? prestamos) '())
        ((= (prestamo-numero (car prestamos)) numero)
         (cons (car prestamos) (prestamos-de-socio numero (cdr prestamos))))
        (else (prestamos-de-socio numero (cdr prestamos)))))
```

Y esta sección, con `filtrar`:

```scheme sin-ejecutar
(define (prestamos-de-socio numero prestamos)
  (filtrar (lambda (p) (= (prestamo-numero p) numero)) prestamos))
```

En la primera, la pregunta, `(= (prestamo-numero (car prestamos)) numero)`, es una línea entre
cinco; las demás son el esqueleto del molde, que hay que leer para estar seguro de que no tiene un
error. En la segunda, el esqueleto está escrito una sola vez, en `filtrar`, y ya se sabe que
funciona: lo que queda para leer es la pregunta. Cada consulta de la sección 8.1 tiene su versión de
orden superior:

| Consulta de la 8.1 | Molde, con recursión | Con orden superior |
|---|---|---|
| `prestamos-abiertos`, `libros-de-autor`, `prestamos-de-socio` | filtrar | `(filtrar criterio lista)` |
| `titulos-de-prestamos` | transformar | `(map función lista)` |
| `libro-de-codigo`, `socio-de-numero` | buscar | `filtrar`, y el primero o `#f` |
| `prestado?` | buscar, por sí o por no | `(alguno? criterio lista)` |
| contar, sumar | acumular | `length`, o `(plegar-derecha + 0 (map columna lista))` |
| `el-mas-antiguo` | máximo | un plegado que se queda con un registro: el ejercicio 8-2-01 |

Las dos versiones dan lo mismo, y no siempre gana la más corta:

- **Se lee la pregunta.** Con orden superior, la consulta dice qué se busca, y no cómo se recorre la
  lista. Si la consulta está mal, el error está en la pregunta, porque el recorrido no se escribe.
- **Las piezas se prueban solas.** El criterio de `titulos-que-cumplen` se puede aplicar a un libro
  suelto, y el resultado de `filtrar` se puede mirar antes de pasarlo a `map`. En la versión
  recursiva, elegir y transformar van mezclados en el mismo `cond`.
- **El costo puede cambiar.** `libro-de-codigo` con `filtrar` recorre toda la lista, y la recursión
  se detiene en el primero que encuentra. Con ocho libros no se nota; con cien mil, sí. `alguno?` no
  tiene ese problema: se detiene, como la búsqueda.
- **No todo es un molde.** Una consulta que mira dos registros seguidos, como los tramos de un viaje
  en la práctica, o que necesita recordar algo del recorrido, no es ni `filtrar` ni `map`. Se escribe
  con recursión, o se prepara antes una lista que sí lo sea: los pares de vuelos consecutivos, por
  ejemplo, que después se filtran.

La cátedra pide a veces la misma función de las dos maneras, una sin `map`, `filtrar` ni plegados, y
otra que no se llama a sí misma. **Verificar** comprueba que las dos den lo mismo, pero no puede ver
cuál de las dos formas tiene el código: esa restricción la revisa quien lo lee.

## La misma receta en otros registros

El ejercicio 4-1-26 escribió cuatro consultas sobre las pistas de una colección de música, todas con
recursión y con la pregunta adentro, y su solución dejó dicho que el proyecto de este capítulo las
iba a escribir de nuevo con funciones que reciben la pregunta. Con las barreras de ese ejercicio,
quedan así:

```scheme sin-ejecutar
(define (tiempo-total pistas)
  (plegar-derecha + 0 (map pista-segundos pistas)))

(define (pistas-del-album album pistas)
  (filtrar (lambda (p) (string=? (pista-album p) album)) pistas))

(define (escuchadas-despues album fecha pistas)
  (filtrar (lambda (p) (fecha-anterior? fecha (pista-escuchada p)))
           (pistas-del-album album pistas)))

(define (agrupadas-por-album pistas)
  (map (lambda (album) (pistas-del-album album pistas))
       (sin-repetidos (map pista-album pistas))))
```

`tiempo-total` es resumir una columna; `pistas-del-album`, elegir filas; `escuchadas-despues`, elegir
filas dos veces, primero por el álbum y después por la fecha. `agrupadas-por-album` arma la lista de
los álbumes, sin repetir, y cambia cada álbum por sus pistas: un `map` sobre otra lista, no sobre las
pistas. `sin-repetidos` es la del ejemplo 3-9-frecuencias, y sigue siendo recursiva. Agrupar de otra
manera, plegando la lista en una tabla, es el tema de la sección 8.5.

## La segunda etapa

Las cinco funciones de la etapa son consultas generales: reciben el criterio, el selector o la
cuenta como argumento, y sirven para cualquier lista de registros. Siguen la convención de la etapa
anterior, la lista que se recorre va al final, y agregan otra: el criterio y el selector van
primero, en el orden en que se usan (primero se eligen las filas, después la columna); solo la
consulta que cruza dos listas recibe la base entera. El bloque trae las barreras, las dos bases,
`filtrar`, `alguno?`, los plegados y `prestamo-abierto?`. **Verificar** prueba cada función sobre
las tres bases y compara sus resultados con los de las consultas recursivas del ejercicio 8-1-01,
que tiene escritas en las pruebas ocultas: por ejemplo, el mayor según el año negado tiene que ser
el más antiguo.

::: ejercicio 8-2-01 Consultas sin recursión
★ **(2)** Escribir cinco consultas sin recursión explícita, con `filtrar`, `map`, `alguno?` y los
plegados:

- `atributo-de-los-que-cumplen`, que recibe un criterio, un selector y una lista de registros, y
  devuelve el campo que da el selector de cada registro que cumple el criterio, en el orden de la
  lista;
- `cantidad-que-cumplen`, cuántos registros de una lista cumplen un criterio;
- `promedio-de-anios`, el promedio de los años de una lista de libros, como número exacto, o `#f`
  si la lista está vacía;
- `el-mayor-segun`, que recibe un criterio de comparación, que aquí no es un predicado sino una
  función del registro a un número, y una lista, y devuelve el registro para el que el criterio da
  el valor más grande; si hay varios, el primero de la lista, y `#f` si la lista está vacía;
- `socios-con-prestamos-abiertos`, que recibe la base y devuelve los socios que tienen al menos un
  préstamo abierto, cada uno una sola vez, en el orden de la lista de socios.

En la base del barrio, el promedio de los años es `7963/4`, una fracción, porque la suma de los ocho
años no es múltiplo de 8; `(el-mayor-segun libro-anio (base-libros biblioteca-del-barrio))` es el
libro 106, de 2011; y los socios con préstamos abiertos son el 1, el 2 y el 3, aunque los préstamos
abiertos aparezcan en el orden 3, 1, 2. En la base escolar, el socio 14 tiene dos préstamos
abiertos, y aparece una vez.

<small>Fuentes: CA-7.24. El selector como parámetro es el de *Concrete Abstractions*, cap. 7; el
resto, con el formato de los parciales de la cátedra y datos propios.</small>
:::

[Solución del ejercicio 8-2-01](./soluciones-8-2.md#ejercicio-8-2-01)

## Lo que viene

La práctica lleva las mismas consultas a otros dominios del examen: la planilla de notas de un
parcial de la cátedra, con la nota de cada alumno, los aprobados y el ejercicio más difícil; y los
viajes en avión de unos pasajeros, con los tramos que hicieron por tierra y los pasajeros que
cumplen varias condiciones a la vez.

En esta etapa, los criterios se escriben cada vez con una `lambda`. La sección 8.3 los arma con
funciones que devuelven funciones, como las fábricas de la sección 5.3: `del-genero` recibe un género
y devuelve el criterio que lo pregunta, y una consulta entera, criterio, selector y resumen, también
se vuelve un valor.

Ejercicios de esta sección: [Práctica 8.2](./practica-8-2.md).
