---
prev:
  text: "Capítulo 8 — Una base de datos"
  link: /parte-1/capitulo-08-una-base-de-datos/
next:
  text: "8.2 Consultas con orden superior"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-2
---

# 8.1 Los registros y la base

Una biblioteca popular presta libros a sus socios. Para saber qué libros tiene, quién se llevó cuál
y cuáles todavía no volvieron, lleva tres listas: la de sus libros, la de sus socios y la de sus
préstamos. Esta primera etapa del proyecto escribe esas tres listas como datos de Scheme y les hace
las primeras preguntas, con lo que ya se sabe: un registro de la sección 4.1 para cada libro, socio
o préstamo, y la recursión del capítulo 3 para recorrer las listas.

La idea que importa en esta etapa es la de la sección 4.1, y la cátedra la llama
**regla de oro**: cada campo de un registro se lee con su selector, y fuera de la barrera nadie usa
`car` ni `cadr` sobre un registro. Las consultas de todo el proyecto, de la 8.1 a la 8.8, se
escriben en el idioma de la biblioteca, con `libro-titulo` y `prestamo-devolucion`, y no saben en
qué lugar de la lista está cada dato.

::: actividad Antes de empezar
Esta es una parte de los datos de la biblioteca. Cada préstamo dice el código del libro, el número
del socio, el día del año en que el libro salió y el día en que volvió; un guion significa que
todavía no volvió.

| Código | Título | Autor | Año |
|---|---|---|---|
| 101 | El faro de arena | ferreyra | 1987 |
| 104 | Poemas para leer en el colectivo | soria | 2003 |
| 106 | Las islas de enfrente | quintana | 2011 |

| Número | Socio |
|---|---|
| 1 | Ana Lucero |
| 3 | Carla Benítez |

| Libro | Socio | Salida | Devolución |
|---|---|---|---|
| 101 | 1 | 10 | 24 |
| 106 | 3 | 41 | — |
| 104 | 1 | 52 | — |

Responder mirando las tablas:

1. ¿Qué títulos se llevó Ana Lucero? ¿Cuántas tablas hubo que mirar para responder?
2. ¿Qué libros están prestados hoy?
3. ¿Cuál es el libro más antiguo de los tres?
4. ¿Cómo se escribiría un libro como una lista de Scheme? ¿Y la devolución de un libro que todavía
   no volvió?

La pregunta 4 la responde el ejemplo de esta sección, que también responde la 1; la 2 y la 3 son
parte del ejercicio 8-1-01.
:::

## Libros, socios y préstamos

La biblioteca guarda tres clases de registro, cada una con sus campos:

- un **libro** tiene un código, un título, un autor, el año en que se publicó y un género;
- un **socio** tiene un número, un nombre y el barrio donde vive;
- un **préstamo** tiene el código del libro que se prestó, el número del socio que se lo llevó, el
  día de salida y el día de devolución.

Los préstamos no copian el título del libro ni el nombre del socio: guardan solo su **clave**, el
código o el número, que alcanza para encontrar el resto en la otra lista. Así, cada dato está
escrito una sola vez, y el préstamo es lo que **cruza** las otras dos listas. El diagrama lo muestra
con la notación de las bases de datos: un libro aparece en ninguno o en muchos préstamos, y un socio
también; cada préstamo es de un solo libro y de un solo socio.

```mermaid
erDiagram
    LIBRO ||--o{ PRESTAMO : "se presta en"
    SOCIO ||--o{ PRESTAMO : "pide"
    LIBRO {
        natural codigo PK
        cadena titulo
        simbolo autor
        natural anio
        simbolo genero
    }
    SOCIO {
        natural numero PK
        cadena nombre
        simbolo barrio
    }
    PRESTAMO {
        natural codigo FK
        natural numero FK
        dia salida
        dia-o-falso devolucion
    }
```

En cada caja va el tipo de cada campo y su nombre. `PK` marca la clave de la lista, el campo que no
se repite; `FK` marca un campo que guarda la clave de otra lista. Los títulos y los nombres son
cadenas, y los autores, los géneros y los barrios, símbolos. Los días son números de día del año,
del 1 al 365: el proyecto no calcula con fechas, y así un plazo es una resta. Un préstamo cuyo
libro todavía no volvió está **abierto**, y su devolución es `#f`, el mismo valor que la sección 3.2
usó para decir «no hay».

## Tres barreras y una base

Cada clase de registro tiene su barrera, como en la sección 4.1: un constructor que arma el registro
y un selector por campo. La base es un registro más, con tres campos: las tres listas.

::: ejemplo 8-1-biblioteca las tres barreras, la base del barrio y las primeras consultas
<small>Fuentes: CA-ej-movie-database. Basado en la base de películas del capítulo 7 de *Concrete
Abstractions*, con otro dominio y datos propios.</small>
:::

- **Los registros, sin etiqueta.** `crea-libro` arma la lista `(codigo titulo autor anio genero)`, y
  los cinco selectores leen cada campo: `libro-anio` es `cadddr`, y `libro-genero`, el `car` de
  `cddddr`, porque R5RS no tiene un `caddddr`. Los registros no llevan una etiqueta al principio,
  como `crea-par` de la sección 4.1 (y como el tramo de la sección 7.1, para quien hizo ese
  proyecto): en la biblioteca un libro nunca se mezcla con un socio en la misma lista, y la etiqueta
  no agregaría nada. El precio aparece en la práctica: nada impide aplicarle a un libro el selector
  de un socio.
- **La base, un registro de tres listas.** `crea-base` junta los libros, los socios y los
  préstamos, y `base-libros`, `base-socios` y `base-prestamos` los devuelven. Una consulta que
  necesita una sola lista la recibe a ella; una que cruza dos recibe la base entera.
- **Los datos, con los constructores.** `biblioteca-del-barrio` tiene 8 libros, 4 socios y 10
  préstamos, y está escrita con `crea-libro`, `crea-socio` y `crea-prestamo`, no como una lista
  citada. Si un día cambia la representación de un registro, los datos siguen sirviendo sin
  reescribirlos. Los préstamos van en el orden en que salieron los libros; tres siguen abiertos,
  los de los libros 106, 104 y 102, y el socio 4 nunca pidió ninguno.
- **Leer un campo.** `(libro-titulo (car (base-libros biblioteca-del-barrio)))` encadena dos
  barreras: `base-libros` da la lista de libros, `car` el primero, que es un elemento de la lista y
  no un campo de un registro, y `libro-titulo` su título. Como el título es una cadena, el intérprete
  lo escribe entre comillas: `"El faro de arena"`.
- **Buscar por la clave.** `libro-de-codigo` es el molde «buscar» de la cátedra, el mismo de
  `alumno-con-legajo` en la sección 3.2: si la lista está vacía, no hay tal libro y la respuesta es
  `#f`; si el primero tiene el código, es la respuesta; si no, se busca en el resto. Los códigos son
  números y se comparan con `=`.
- **La traza.** `(libro-de-codigo 102 l)`, con `l` los ocho libros: el primero tiene el código 101,
  que no es el buscado, y la búsqueda sigue con el resto; el primero del resto tiene el 102, y es la
  respuesta. Las dos últimas formas del ejemplo muestran esos dos renglones.
- **Elegir los de un socio.** `prestamos-de-socio` es el molde «filtrar»: cada préstamo se agrega
  al resultado si es del socio, o se saltea. La socia 1 tiene cuatro préstamos, y el socio 4,
  ninguno: la lista vacía, no `#f`. Una búsqueda que no encuentra da `#f`, y un filtro que no
  encuentra, la lista vacía, porque «ningún préstamo» también es una lista de préstamos.
- **Cruzar dos listas.** `titulos-prestados-a` responde la pregunta 1 de la actividad. Primero elige
  los préstamos del socio; después, `titulos-de-prestamos`, el molde «transformar», cambia cada
  préstamo por el título de su libro, que busca en la lista de libros con `libro-de-codigo`. Por
  eso recibe la base: necesita los préstamos y los libros.

Para probar una variante: evaluar `(titulos-prestados-a 1 biblioteca-del-barrio)`, la pregunta 1 de
la actividad con la base completa, que da cuatro títulos; escribir `socios-de-barrio`, los socios
que viven en un barrio dado, con el molde «filtrar»; cambiar `titulos-prestados-a` para que dé los
títulos de los préstamos todavía abiertos de un socio; y mirar qué pasa con `titulos-prestados-a` si
un préstamo tiene el código de un libro que no está en la lista de libros.

## La regla de oro

En el trabajo práctico de la cátedra, una base de animales de una veterinaria también es una lista
de registros, y los dos primeros ejercicios piden escribir `edad` y `caracteristicas`, los selectores
de dos campos, antes de cualquier consulta. Es la regla de oro: un selector por campo, y en el resto
del código nunca `cadr` sobre un registro. Tiene tres ventajas:

- **Se lee en el idioma del problema.** `(prestamo-devolucion p)` dice qué se busca, y `(cadddr p)`
  obliga a contar.
- **Se puede cambiar la representación** tocando solo la barrera, como hace en el otro proyecto el
  ejercicio 7-1-05 con el tramo. Si un día los campos de un libro se guardan en otro orden, o en un
  vector, se cambian `crea-libro` y los selectores, y ninguna consulta cambia. Agregar un campo,
  como la editorial, pide algo más: un parámetro en `crea-libro`, un selector nuevo y el dato de
  cada libro; las consultas ya escritas tampoco cambian.
- **Un error se ve en el nombre.** `(socio-nombre (car (base-libros b)))` está mal, y se nota al
  leerlo: se le pide el nombre de socio a un libro. Con `cadr` en los dos lugares, el error sería
  invisible.

Lo que la regla no hace es impedir ese error: como los registros no tienen etiqueta,
`socio-nombre` aplicado a un libro devuelve su título sin protestar. El ejercicio 8-1-02 lo muestra.
Con etiquetas, como los registros de la sección 4.1, un predicado podría comprobarlo; en este
proyecto la disciplina está en los nombres.

## Las consultas del examen

El ejercicio 4 de los parciales de la cátedra pide, sobre una base como esta, una serie de
consultas, cada una una función con su firma y su propósito: buscar un registro por su clave,
quedarse con los que cumplen algo, contar, encontrar el mayor. Con recursión, cada consulta es uno
de los moldes que la cátedra enseña en su primera clase de Scheme, y que el capítulo 3 presentó con
esos mismos nombres:

| Molde | Caso base | Caso recursivo | En esta etapa |
|---|---|---|---|
| Buscar | `#f` | si el primero es el buscado, se devuelve; si no, se busca en el resto | `libro-de-codigo`, `socio-de-numero`, `prestado?` |
| Filtrar | `'()` | se agrega el primero o se saltea | `prestamos-de-socio`, `prestamos-abiertos`, `libros-de-autor` |
| Transformar | `'()` | se cambia el primero y se sigue con el resto | `titulos-de-prestamos` |
| Máximo | queda un solo elemento | el máximo del resto, guardado con `let`, se compara con el primero | `el-mas-antiguo` |

El diseño es el de siempre, en cuatro pasos: un ejemplo concreto, su estructura (el primer registro
y el resto), el resultado de la consulta sobre el resto, y cómo combinarlo con el primero. La
pregunta que decide cada caso usa siempre un selector: `(libro-autor (car libros))`, nunca
`(caddr (car libros))`.

En el molde «máximo», el empate pide una decisión. Si dos libros tienen el año más chico, hay que
decidir cuál de los dos es el más antiguo. El enunciado del ejercicio 8-1-01 lo fija: el que aparece
primero en la lista. Con `<=` al comparar el primero con el más antiguo del resto, el primero gana
los empates; con `<`, ganaría el del resto, que está más atrás.

Cada una de estas consultas lleva su pregunta escrita adentro: `libros-de-autor` compara el autor,
y `prestamos-abiertos` mira la devolución. Son de **primer orden**. La sección 8.2 las escribe otra
vez con `filtrar`, que recibe la pregunta como argumento, y la 8.3 arma las preguntas con funciones
que devuelven funciones.

## Prestar y devolver

Cuando un socio se lleva un libro, la biblioteca anota un préstamo nuevo; cuando lo devuelve,
completa la devolución. En Scheme sin efectos, eso no cambia la base: como en la sección 4.1,
«cambiar un campo es construir otro registro». Prestar devuelve una **base nueva**, con los mismos
libros, los mismos socios y un préstamo más; devolver, una base nueva cuyo préstamo abierto de ese
libro tiene ahora un día de devolución. La base vieja sigue igual, y se puede seguir consultando:

```scheme sin-ejecutar
(define despues (con-prestamo 108 4 70 biblioteca-del-barrio))
(prestado? 108 (base-prestamos despues))               ; ⇒ #t
(prestado? 108 (base-prestamos biblioteca-del-barrio)) ; ⇒ #f
```

Escribir `con-prestamo` y `con-devolucion` es el ejercicio 8-1-04, en la práctica. Cuando el pedido
no tiene sentido, como devolver un libro que no estaba prestado, la respuesta es un símbolo que lo
dice, como los errores que la sección 4.1 devolvía como valores.

## La primera etapa

Las cinco consultas de la etapa se escriben con recursión, con los moldes de la tabla, y sin
`filtrar`, `map` ni plegados: la comparación con las versiones de orden superior es el tema de la
sección 8.2. El bloque trae escritas las barreras del ejemplo, `biblioteca-del-barrio` y otra base,
`biblioteca-escolar`, con 15 libros, 7 socios y 25 préstamos. **Verificar** las prueba con esas dos
bases y con una tercera, definida solo en las pruebas ocultas, con claves que no están, listas
vacías, un socio sin préstamos y empates en el más antiguo.

::: ejercicio 8-1-01 Consultas de primer orden
★ **(1)** Escribir cinco consultas, todas con recursión:

- `socio-de-numero`, que recibe un número y la lista de socios, y devuelve el socio con ese número,
  o `#f` si no hay ninguno;
- `prestamos-abiertos`, los préstamos de una lista cuyo libro todavía no volvió, en el orden de la
  lista;
- `libros-de-autor`, que recibe un autor y la lista de libros, y devuelve sus libros, en el orden de
  la lista;
- `prestado?`, que recibe un código y la lista de préstamos, y responde `#t` si el libro de ese
  código tiene un préstamo abierto, y `#f` si no;
- `el-mas-antiguo`, el libro de menor año de una lista; si hay varios, el que aparece primero, y
  `#f` si la lista está vacía.

En la base del barrio, `(socio-de-numero 3 (base-socios biblioteca-del-barrio))` es `(3 "Carla
Benítez" centro)`, `(prestado? 106 (base-prestamos biblioteca-del-barrio))` es `#t`, y `(prestado?
101 (base-prestamos biblioteca-del-barrio))` es `#f`: el 101 se prestó dos veces, y volvió las dos.
Un libro puede haberse prestado varias veces: que su primer préstamo esté cerrado no dice nada del
último.

<small>Fuentes: FRSF-tp3-2C2025-C-1..9, FRSF-parcial-1C2026-biblioteca. Con el formato del trabajo
práctico y de los parciales de la cátedra, y datos propios.</small>
:::

[Solución del ejercicio 8-1-01](./soluciones-8-1.md#ejercicio-8-1-01)

## Lo que viene

La práctica predice el valor de consultas sobre la base, con la trampa de la regla de oro; lleva las
mismas ideas a otro dominio, las existencias de un almacén y las mercaderías que llegan; y presta y
devuelve libros construyendo bases nuevas.

La sección 8.2 escribe otra vez las consultas de esta etapa, sin recursión explícita: elegir filas es
`filtrar`, elegir columnas es `map` con un selector, y resumir es un plegado.

Ejercicios de esta sección: [Práctica 8.1](./practica-8-1.md).
